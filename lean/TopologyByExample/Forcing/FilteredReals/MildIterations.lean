/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.FilteredReals.Internal
public import TopologyByExample.Forcing.Iteration.FiniteSupport.CountableTraces
public import TopologyByExample.Forcing.SouslinFree.Preserve
import TopologyByExample.Forcing.CohenSymmetry.FiniteMeet
import TopologyByExample.Forcing.GenericLSpace.Traces
import TopologyByExample.Forcing.Iteration.FiniteSupport.Kept
import TopologyByExample.Forcing.Iteration.FiniteSupport.TraceTables
import TopologyByExample.Forcing.LabelCovers.Definable
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Forcing.QSetIteration.Preserve
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# The filtration of the reals of a finite support iteration

Start with the continuum hypothesis and iterate ccc orders of size at most `ℵ₁` with finite
supports for `ω₂` stages. Each iterand either has only countably many compatibility traces on
every countable set or adds no subset of `ω`. We show that the subsets of `ω` in the extensions
by the stages form a filtration with countable traces.

Let `x` be a subset of `ω` in the extension by the stage `α`, and let `β < α`. By induction on `α`
we find in the later extension a countable family of subsets of `x`, each in the extension by
`β`, cofinal under inclusion among all such subsets. At a successor read a table of decisions for
the complement of `x` on countably many compatibility traces. At a limit of countable cofinality
consider sets of numbers forced into `x` by the members of the generic filter with support in
`γ`, for countably many `γ`. At other limits `x` belongs to an earlier extension.

This file was written by Claude (Anthropic's AI model) and revised by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CohenSymmetry

namespace Book

section Bases

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R C D J x : ZFSet.{u}}

/-- The members of `C` are subsets of `x` in `R`, and every subset of `x` in `R` is contained in a
member of `C`. -/
private def Base (R x C : ZFSet.{u}) : Prop :=
  (∀ c ∈ C, c ∈ R ∧ c ⊆ x) ∧ ∀ a ∈ R, a ⊆ x → ∃ c ∈ C, a ⊆ c

/-- The model has a countable set of subsets of `x` in `R` which contain all others. -/
private def Traced (N : Set ZFSet.{u}) (R x : ZFSet.{u}) : Prop :=
  ∃ C ∈ N, IsCountableIn N C ∧ Base R x C

omit [TransitiveModel N] in
private theorem Traced.mono {N' : Set ZFSet.{u}} (hN : N ⊆ N')
    (h : Traced N R x) : Traced N' R x :=
  let ⟨C, hC, hc, h⟩ := h
  ⟨C, hN hC, hc.in_larger_model hN, h⟩

/-- Countable sets chosen for countably many indices have a countable union. -/
private theorem exists_union {E : ZFSet.{u}} (hE : E ∈ N) (hJ : J ∈ N) (hJc : IsCountableIn N J)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable2 N Q)
    (h : ∀ j ∈ J, ∃ D ∈ N, IsCountableIn N D ∧ D ⊆ E ∧ Q j D) :
    ∃ C ∈ N, IsCountableIn N C ∧ C ⊆ E ∧ (∀ c ∈ C, ∃ j ∈ J, ∃ D, Q j D ∧ c ∈ D) ∧
      ∀ j ∈ J, ∃ D, Q j D ∧ D ⊆ C := by
  have hS : cntSubsetsIn N E ∈ N := cntSubsetsIn_mem hE
  obtain ⟨f, hf, hfun, hfs⟩ := Singular.select_rel hJ hS hQ fun j hj ↦ by
    obtain ⟨D, hD, h1, h2, h3⟩ := h j hj
    exact ⟨D, (mem_cntSubsetsIn hE).mpr ⟨hD, h2, h1⟩, h3⟩
  have hR : Definable2 N fun j c ↦ ∃ D ∈ cntSubsetsIn N E, ZFSet.pair j D ∈ f ∧ c ∈ D := by zfdef
  have hv {j D : ZFSet.{u}} (h : ZFSet.pair j D ∈ f) : D ∈ N ∧ D ⊆ E ∧ IsCountableIn N D :=
    (mem_cntSubsetsIn hE).mp (ZFSet.pair_mem_prod.mp (hfun.1 h)).2
  refine ⟨ZFSet.sep (fun c ↦ ∃ j ∈ J, ∃ D ∈ cntSubsetsIn N E, ZFSet.pair j D ∈ f ∧ c ∈ D) E,
    sep_mem_of_definable (by zfdef) hE, isCountableIn_biUnion hJ hE hJc hR
      fun j hj ↦ ?_, ZFSet.sep_subset, fun c hc ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨D, hD, hu⟩ := hfun.2 j hj
    have he : ZFSet.sep (fun c ↦ ∃ D ∈ cntSubsetsIn N E, ZFSet.pair j D ∈ f ∧ c ∈ D) E = D := by
      ext c
      rw [ZFSet.mem_sep]
      constructor
      · rintro ⟨-, D', -, h1, h2⟩
        exact hu D' h1 ▸ h2
      · exact fun h ↦ ⟨(hv hD).2.1 h, D, (ZFSet.pair_mem_prod.mp (hfun.1 hD)).2, hD, h⟩
    exact he ▸ (hv hD).2.2
  · obtain ⟨-, j, hj, D, -, h1, h2⟩ := ZFSet.mem_sep.mp hc
    exact ⟨j, hj, D, hfs j D h1, h2⟩
  · obtain ⟨D, hD, -⟩ := hfun.2 j hj
    exact ⟨D, hfs j D hD, fun c hc ↦ ZFSet.mem_sep.mpr ⟨(hv hD).2.1 hc, j, hj, D,
      (ZFSet.pair_mem_prod.mp (hfun.1 hD)).2, hD, hc⟩⟩

/-- If each subset of `x` in `R` is contained in one of countably many subsets of `x` for which
there are countable sets as required, then there is one for `x`. -/
private theorem traced_of_pieces (hR : R ∈ N) (hJ : J ∈ N) (hJc : IsCountableIn N J)
    (hJx : ∀ y ∈ J, y ⊆ x ∧ Traced N R y) (h : ∀ a ∈ R, a ⊆ x → ∃ y ∈ J, a ⊆ y) :
    Traced N R x := by
  have hB : Definable2 N (Base R) := by
    unfold Base
    zfdef
  obtain ⟨C, hC, hCc, -, h1, h2⟩ := exists_union hR hJ hJc hB fun y hy ↦ by
    obtain ⟨D, hD, hDc, h1⟩ := (hJx y hy).2
    exact ⟨D, hD, hDc, fun c hc ↦ (h1.1 c hc).1, h1⟩
  refine ⟨C, hC, hCc, fun c hc ↦ ?_, fun a ha hax ↦ ?_⟩
  · obtain ⟨y, hy, D, hD, hcD⟩ := h1 c hc
    exact ⟨(hD.1 c hcD).1, (hD.1 c hcD).2.trans (hJx y hy).1⟩
  · obtain ⟨y, hy, hay⟩ := h a ha hax
    obtain ⟨D, hD, hDC⟩ := h2 y hy
    obtain ⟨c, hc, hac⟩ := hD.2 a ha hay
    exact ⟨c, hDC hc, hac⟩

end Bases

variable {M : CTM.{u}} {B : Book M} {α β : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- In one extension by a ccc order with countable traces, every ideal of old
subsets cut out by a new real has a countable cofinal family. -/
private theorem traced_of_countableTraces
    {U V : Set ZFSet.{u}} [TransitiveModel U] [TransitiveModel V]
    (hu : U ⊆ V) {Q : ForcingPoset U} (hc : HasCCC U Q) (ht : HasCountableTraces U Q)
    {H x D : ZFSet.{u}} (hh : H ⊆ Q.P)
    (hdir : ∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q)
    (hgen : ∀ E ∈ U, (∀ p ∈ Q.P, ∃ q ∈ E, q ∈ Q.P ∧ Q.Le q p) → ∃ p ∈ H, p ∈ E)
    (hx : x ∈ V) (hd : D ∈ U)
    (hm : ∀ p q n, Q.Le q p → ZFSet.pair p n ∈ D → ZFSet.pair q n ∈ D)
    (he : ∀ n ∈ ZFSet.omega, n ∈ ZFSet.omega \ x ↔ ∃ p ∈ H, ZFSet.pair p n ∈ D) :
    Traced V (powersetIn U ZFSet.omega) x := by
  obtain ⟨L, hl, hlc, hrep⟩ := ht.exists_tables hc omega_mem isCountableIn_omega hd
  have hv := hu hl
  let A := powersetIn U ZFSet.omega
  let C := ZFSet.sep (fun y ↦ y ⊆ x ∧ ∃ X ∈ L, y = ZFSet.omega \ X) A
  have hC : C ∈ V := sep_mem_of_definable (by
    zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff]) (hu (powersetIn_mem omega_mem))
  refine ⟨C, hC, ?_, fun _ hy ↦ ⟨(ZFSet.mem_sep.mp hy).1,
    (ZFSet.mem_sep.mp hy).2.1⟩, fun a ha hax ↦ ?_⟩
  · exact isCountableIn_of_injective hC hv (hlc.in_larger_model hu)
      (R := fun i y ↦ y = ZFSet.omega \ i)
      (by zfdef [LabelCovers.def_sdiff, LabelCovers.closed_sdiff])
      (fun _ hy ↦ (ZFSet.mem_sep.mp hy).2.2) (fun _ _ _ _ _ _ e f ↦ e.trans f.symm)
  obtain ⟨haU, haω⟩ := (mem_powersetIn omega_mem).mp ha
  let Bad (p : ZFSet.{u}) := ∃ n ∈ a, ZFSet.pair p n ∈ D
  let E := ZFSet.sep (fun p ↦ Bad p ∨ ∀ q ∈ Q.P, ZFSet.pair q p ∈ Q.le → ¬ Bad q) Q.P
  have hE : E ∈ U := by
    have := Q.P_mem
    have := Q.le_mem
    exact sep_mem_of_definable (by unfold Bad; zfdef) Q.P_mem
  obtain ⟨p, hp, hpE⟩ := hgen E hE fun p hp ↦ by
    by_cases h : ∃ q ∈ Q.P, Q.Le q p ∧ Bad q
    · obtain ⟨q, hq, hqp, hq'⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hq'⟩, hq, hqp⟩
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hq' ↦ h ⟨q, hq, hqp, hq'⟩⟩,
      hp, .refl hp⟩
  have hno := (ZFSet.mem_sep.mp hpE).2.resolve_left fun ⟨n, hn, hpn⟩ ↦
    (ZFSet.mem_sdiff.mp ((he n (haω hn)).mpr ⟨p, hp, hpn⟩)).2 (hax hn)
  obtain ⟨X, hX, hr⟩ := hrep p (hh hp)
  have hsub : ZFSet.omega \ X ⊆ x := by
    intro n hn
    obtain ⟨hnω, hnn⟩ := ZFSet.mem_sdiff.mp hn
    by_contra hnx
    obtain ⟨q, hq, hqn⟩ := (he n hnω).mp (ZFSet.mem_sdiff.mpr ⟨hnω, hnx⟩)
    obtain ⟨r, hrr, hrp, hrq⟩ := hdir p hp q hq
    exact hnn ((hr n hnω).1 r (hh hrr) hrp (hm _ _ _ hrq hqn))
  have hmX : ZFSet.omega \ X ∈ A := (mem_powersetIn omega_mem).mpr
    ⟨sdiff_mem omega_mem (trans hl hX), fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩
  refine ⟨_, ZFSet.mem_sep.mpr ⟨hmX, hsub, X, hX, rfl⟩, fun n hn ↦
    ZFSet.mem_sdiff.mpr ⟨haω hn, fun hnX ↦ ?_⟩⟩
  obtain ⟨q, -, ⟨r, hrr, hrq, hrp⟩, hqn⟩ := (hr n (haω hn)).2 hnX
  exact hno r hrr hrp ⟨n, hn, hm _ _ _ hrq hqn⟩

/-- The active iterands have countable traces or settle all subsets of `ω`. -/
@[expose] def TraceSteps (B : Book M) : Prop :=
  ∀ β, ∀ hβ : β ∈ aleph2In M.carrier, B.Good β → ∀ K,
    ∀ hK : IsGeneric (B.poset (B.index_lt hβ)) K,
      CountableTraces (aleph1In M.carrier) (B.rel hβ K) ∨
      Settles (M.extend _ hK).carrier (aleph1In M.carrier) ZFSet.omega (B.rel hβ K)

/-- Combine the cuts for this stage with the cuts at all earlier stages. -/
private theorem traced_succ (hβ : β ∈ aleph2In M.carrier) (hgood : B.Good β)
    (hG : IsGeneric (B.poset (B.index_succ hβ)) G)
    (hK : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β)) {R x : ZFSet.{u}}
    (ht : CountableTraces (aleph1In M.carrier) (B.rel hβ (B.res G β)))
    (hR : R ∈ (M.extend _ hK).carrier) (hRω : ∀ a ∈ R, a ⊆ ZFSet.omega)
    (h : ∀ y ∈ (M.extend _ hK).carrier, y ⊆ ZFSet.omega → Traced (M.extend _ hK).carrier R y)
    (hx : x ∈ (M.extend _ hG).carrier) : Traced (M.extend _ hG).carrier R x := by
  have hu := (fsFrame M.carrier).extension_res_subset B.mem B.func (B.index_succ hβ)
    (B.index_lt hβ) hG hK
  obtain ⟨hc, hct⟩ := fsStagePoset_traces M B.mem B.func hβ hgood hK ht
  obtain ⟨D, hd, hm, he⟩ := (fsFrame M.carrier).exists_succ_table (hb := B.mem)
    (hbf := B.func) (hβ := hβ) (hα := B.index_succ hβ) hgood hG hK omega_mem
    (sdiff_mem omega_mem hx)
  have hlast := (fsFrame M.carrier).coord_succ (hb := B.mem) (hbf := B.func)
    (hβ := hβ) (hα := B.index_succ hβ) hgood hG hK
  obtain ⟨J, hJ, hj, hcut, hcof⟩ :=
    traced_of_countableTraces hu hc hct ZFSet.sep_subset hlast.2.1 hlast.2.2 hx hd hm he
  refine traced_of_pieces (hu hR) hJ hj (fun y hy ↦ ?_) fun a ha hax ↦
    hcof a ((mem_powersetIn omega_mem).mpr ⟨trans hR ha, hRω a ha⟩) hax
  obtain ⟨hy', hys⟩ := hcut y hy
  obtain ⟨hym, hyω⟩ := (mem_powersetIn omega_mem).mp hy'
  exact ⟨hys, (h y hym hyω).mono hu⟩

/-- A limit with a countable cofinal set `K`. The set `R` belongs to the extension by `β₀`. -/
private theorem traced_limit {β₀ K R x : ZFSet.{u}} (hα : B.Index α) (h0 : α ≠ ∅)
    (hlim : ∀ β ∈ α, insert β β ∈ α) (hβ₀ : β₀ ∈ α) (hK : K ∈ M.carrier)
    (hKc : IsCountableIn M.carrier K) (hKα : K ⊆ α) (hcof : ∀ γ ∈ α, ¬ K ⊆ γ)
    (hG : IsGeneric (B.poset hα) G)
    (hK₀ : IsGeneric (B.poset (B.index_of_mem hα hβ₀)) (B.res G β₀))
    (hR : R ∈ (M.extend _ hK₀).carrier) (hRω : ∀ a ∈ R, a ⊆ ZFSet.omega)
    (h : ∀ β, ∀ hβ : β ∈ α, β₀ ⊆ β →
      ∀ hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β),
        ∀ y ∈ (M.extend _ hK).carrier, y ⊆ ZFSet.omega → Traced (M.extend _ hK).carrier R y)
    (hx : x ∈ (M.extend _ hG).carrier) : Traced (M.extend _ hG).carrier R x := by
  have hαM := B.index_mem hα
  have hαo := B.index_ordinal hα
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hMG : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  let P := B.poset hα
  have hP := P.P_mem
  have hPl := P.le_mem
  have hβ₀i := B.index_of_mem hα hβ₀
  have hR' : R ∈ (M.extend _ hG).carrier := extend_mono hα hβ₀i (B.subset_of_mem hα hβ₀) hG hK₀ hR
  obtain ⟨F, hF, hFm, hxF⟩ := exists_decisions M _ hG hx hω
  -- The condition `p` forces that `n` belongs to `x`.
  let S (p n : ZFSet.{u}) : Prop := ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le →
    ∃ r ∈ P.P, ZFSet.pair r q ∈ P.le ∧ ZFSet.pair r n ∈ F
  have hS {N : Set ZFSet.{u}} [TransitiveModel N] (hN : M.carrier ⊆ N) : Definable2 N S := by
    have := hN hP
    have := hN hPl
    have := hN hF
    dsimp only [S]
    zfdef
  let g := genericSet P G
  have hg : g ∈ (M.extend _ hG).carrier := genericSet_mem_genericExtension _ hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ g ↔ p ∈ G := mem_genericSet hG.subset
  let Y (γ y : ZFSet.{u}) : Prop :=
    ∀ n ∈ ZFSet.omega, n ∈ y ↔ ∃ p ∈ g, dom p ⊆ γ ∧ S p n
  have hωG := hMG hω
  have hYd : Definable2 (M.extend _ hG).carrier Y := by
    have := hS hMG
    dsimp only [Y]
    zfdef [this]
  let E := powersetIn (M.extend _ hG).carrier ZFSet.omega
  have hE : E ∈ (M.extend _ hG).carrier := powersetIn_mem hωG
  have hKG := hMG hK
  have hβG := hMG (B.index_mem hβ₀i)
  let J := ZFSet.sep (fun y ↦ ∃ γ ∈ K, β₀ ⊆ γ ∧ Y γ y) E
  have hJ : J ∈ (M.extend _ hG).carrier := sep_mem_of_definable (by zfdef [hYd]) hE
  have hJω {y : ZFSet.{u}} (hy : y ∈ J) := ((mem_powersetIn hωG).mp (ZFSet.mem_sep.mp hy).1).2
  have hres {p γ : ZFSet.{u}} (hγ : γ ∈ α) : p ∈ B.res G γ ↔ p ∈ G ∧ dom p ⊆ γ := by
    have h1 (hp : p ∈ G) := mem_fsDomain_iff_dom_subset (p := p)
      (B.index_mem (B.index_of_mem hα hγ)) hαM (B.subset_of_mem hα hγ)
    exact ⟨fun h ↦ ⟨h.1, ((h1 h.1).mp h.2).2⟩, fun h ↦ ⟨h.1, (h1 h.1).mpr ⟨hG.subset h.1, h.2⟩⟩⟩
  -- Every member of the filter belongs to a stage in `K` above `β₀`.
  have hstage {p : ZFSet.{u}} (hp : p ∈ G) : ∃ γ ∈ K, β₀ ⊆ γ ∧ dom p ⊆ γ := by
    obtain ⟨-, hps, -, hpf⟩ := (mem_fsDomain hαM).mp (hG.subset hp)
    obtain ⟨γ, hγ, hpγ⟩ := exists_bound_finite_subset_limit hαo h0 hlim (fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hx
      exact (ZFSet.pair_mem_prod.mp (hps hy)).1) hpf
    obtain ⟨δ, hδ, hγδ, h0δ⟩ : ∃ δ ∈ α, γ ⊆ δ ∧ β₀ ⊆ δ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem hβ₀) with h | rfl | h
      exacts [⟨β₀, hβ₀, (hαo.mem hβ₀).isTransitive _ h, fun _ h ↦ h⟩,
        ⟨γ, hγ, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨γ, hγ, fun _ h ↦ h, (hαo.mem hγ).isTransitive _ h⟩]
    obtain ⟨β, hβK, hβδ⟩ : ∃ β ∈ K, β ∉ δ := by
      by_contra! h
      exact hcof δ hδ h
    have hδβ : δ ⊆ β := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hδ) (hαo.mem (hKα hβK)) with h | rfl | h
      exacts [(hαo.mem (hKα hβK)).isTransitive _ h, fun _ h ↦ h, (hβδ h).elim]
    exact ⟨β, hβK, h0δ.trans hδβ, fun x hx ↦ hδβ (hγδ (hpγ hx))⟩
  have hSx {p n : ZFSet.{u}} (hp : p ∈ G) (hn : n ∈ ZFSet.omega) (h1 : S p n) : n ∈ x := by
    have hnM := trans hω hn
    obtain ⟨r, hr, hrn⟩ := IsGeneric.meets_of_refinements hG (F := fun r ↦ ZFSet.pair r n ∈ F ∨
        ¬∃ s ∈ P.P, ZFSet.pair s r ∈ P.le ∧ ZFSet.pair s p ∈ P.le)
        (by have := trans hP (hG.subset hp); zfdef) fun q hq ↦ by
      have hqP := hG.subset hq
      by_cases h2 : ∃ s ∈ P.P, ZFSet.pair s q ∈ P.le ∧ ZFSet.pair s p ∈ P.le
      · obtain ⟨s, hs, hsq, hsp⟩ := h2
        obtain ⟨r, hr, hrs, hrn⟩ := h1 s hs hsp
        exact ⟨r, hr, P.le_trans hrs hsq, .inl hrn⟩
      · exact ⟨q, hqP, P.le_refl q hqP, .inr h2⟩
    rcases hrn with hrn | hrn
    · exact (hxF n hn).mpr ⟨r, hr, hrn⟩
    · obtain ⟨s, hs, h2, h3⟩ := hG.directed hr hp
      exact (hrn ⟨s, hG.subset hs, h2, h3⟩).elim
  refine traced_of_pieces hR' hJ ?_ (fun y hy ↦ ⟨fun n hny ↦ ?_, ?_⟩) fun a ha hax ↦ ?_
  · refine isCountableIn_of_injective hJ hKG (hKc.in_larger_model hMG) hYd
      (fun y hy ↦ ?_) fun γ _ y hy y' hy' h1 h2 ↦ ?_
    · obtain ⟨-, γ, hγ, -, h⟩ := ZFSet.mem_sep.mp hy
      exact ⟨γ, hγ, h⟩
    · ext n
      exact ⟨fun hn ↦ (h2 n (hJω hy hn)).mpr ((h1 n (hJω hy hn)).mp hn),
        fun hn ↦ (h1 n (hJω hy' hn)).mpr ((h2 n (hJω hy' hn)).mp hn)⟩
  · obtain ⟨-, γ, -, -, h1⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨p, hp, -, hpn⟩ := (h1 n (hJω hy hny)).mp hny
    exact hSx (hgm.mp hp) (hJω hy hny) hpn
  · obtain ⟨-, γ, hγK, h0γ, h1⟩ := ZFSet.mem_sep.mp hy
    have hγ := hKα hγK
    have hγi := B.index_of_mem hα hγ
    have hKγ := res_generic hα hγi (B.subset_of_mem hα hγ) hG
    have hMK : M.carrier ⊆ (M.extend _ hKγ).carrier := subset_genericExtension _ hKγ.one_mem
    have hgγ : genericSet (B.poset hγi) (B.res G γ) ∈ (M.extend _ hKγ).carrier :=
      genericSet_mem_genericExtension _ hKγ.toIsFilter
    refine (h γ hγ h0γ hKγ y ?_ (hJω hy)).mono (extend_mono hα hγi (B.subset_of_mem hα hγ) hG hKγ)
    have he : y = ZFSet.sep (fun n ↦ ∃ p ∈ genericSet (B.poset hγi) (B.res G γ), S p n)
        ZFSet.omega := by
      ext n
      rw [ZFSet.mem_sep]
      have h2 : (∃ p ∈ genericSet (B.poset hγi) (B.res G γ), S p n) ↔
          ∃ p ∈ g, dom p ⊆ γ ∧ S p n := exists_congr fun p ↦ by
        rw [mem_genericSet hKγ.subset, hres hγ, hgm, and_assoc]
      rw [h2]
      exact ⟨fun hn ↦ ⟨hJω hy hn, (h1 n (hJω hy hn)).mp hn⟩, fun hn ↦ (h1 n hn.1).mpr hn.2⟩
    rw [he]
    exact sep_mem_of_definable (by have := hS hMK; zfdef [this]) (hMK hω)
  · -- Some condition in the generic filter forces that `a` is contained in `x`.
    have haω := hRω a ha
    obtain ⟨U, hU, -, haU⟩ := exists_decisions M _ hK₀ (trans hR ha) hω
    let Q := (B.poset hβ₀i).P
    have hQ : Q ∈ M.carrier := (B.poset hβ₀i).P_mem
    let D (p : ZFSet.{u}) : Prop := ∃ n ∈ ZFSet.omega, ∃ u ∈ Q, ZFSet.pair u n ∈ U ∧
      ZFSet.pair p u ∈ P.le ∧ ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ZFSet.pair q n ∉ F
    have hD : Definable1 M.carrier D := by
      dsimp only [D]
      zfdef
    obtain ⟨p, hp, hpD⟩ := IsGeneric.meets_of_refinements hG
        (F := fun p ↦ D p ∨ ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ¬D q) (by zfdef [hD]) fun p hp ↦ by
      have hpP := hG.subset hp
      by_cases h1 : ∃ q ∈ P.P, ZFSet.pair q p ∈ P.le ∧ D q
      · obtain ⟨q, hq, hqp, h1⟩ := h1
        exact ⟨q, hq, hqp, .inl h1⟩
      · exact ⟨p, hpP, P.le_refl p hpP, .inr fun q hq h2 h3 ↦ h1 ⟨q, hq, h2, h3⟩⟩
    have hpD : ∀ q ∈ P.P, ZFSet.pair q p ∈ P.le → ¬D q := by
      refine hpD.resolve_left fun ⟨n, hn, u, hu, h1, h2, h3⟩ ↦ ?_
      have huG : u ∈ G := hG.upward hp (domain_mono hα hβ₀i (B.subset_of_mem hα hβ₀) hu) h2
      have hna : n ∈ a := (haU n hn).mpr ⟨u, ⟨huG, hu⟩, h1⟩
      obtain ⟨v, hv, h4⟩ := (hxF n hn).mp (hax hna)
      obtain ⟨r, hr, hrp, hrv⟩ := hG.directed hp hv
      exact h3 r (hG.subset hr) hrp (hFm v r n hrv h4)
    obtain ⟨γ, hγK, h0γ, hpγ⟩ := hstage hp
    have hγ := hKα hγK
    have hKγ := res_generic hα (B.index_of_mem hα hγ) (B.subset_of_mem hα hγ) hG
    let y := ZFSet.sep (fun n ↦ ∃ p ∈ g, dom p ⊆ γ ∧ S p n) ZFSet.omega
    have hγG := hMG (trans hK hγK)
    have hy : y ∈ (M.extend _ hG).carrier :=
      sep_mem_of_definable (by have := hS hMG; zfdef [this]) hωG
    refine ⟨y, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωG).mpr ⟨hy, ZFSet.sep_subset⟩, γ, hγK, h0γ,
      fun n hn ↦ ZFSet.mem_sep.trans (and_iff_right hn)⟩, fun n hn ↦
        ZFSet.mem_sep.mpr ⟨haω hn, ?_⟩⟩
    obtain ⟨u, hu, hun⟩ := (haU n (haω hn)).mp hn
    have hu' : u ∈ B.res G γ := (hres hγ).mpr ⟨hu.1, ((hres hβ₀).mp hu).2.trans h0γ⟩
    obtain ⟨r, hr, hrp, hru⟩ := hKγ.directed ((hres hγ).mpr ⟨hp, hpγ⟩) hu'
    have hrG := ((hres hγ).mp hr).1
    have hle {s t : ZFSet.{u}} (h : (B.poset (B.index_of_mem hα hγ)).Le s t) :
        ZFSet.pair s t ∈ P.le :=
      (fsIter_le_iff_of_mem hα (B.index_of_mem hα hγ) (B.subset_of_mem hα hγ) h.mem_left
        h.mem_right).mpr h
    refine ⟨r, hgm.mpr hrG, ((hres hγ).mp hr).2, fun q hq hqr ↦ ?_⟩
    by_contra! h3
    exact hpD q hq (P.le_trans hqr (hle hrp)) ⟨n, haω hn, u, hu.2, hun,
      P.le_trans hqr (hle hru), h3⟩

/-- **Traces between stages.** If `R` is a set of subsets of `ω` in the extension by the stage `β₀`,
then for each subset `x` of `ω` in a later extension there are countably many subsets of `x` in `R`
which contain all others. -/
private theorem traced_extend (hB : B.TraceSteps) {R β₀ : ZFSet.{u}} (hβ₀ : B.Index β₀)
    {K₀ : Set ZFSet.{u}} (hK₀ : IsGeneric (B.poset hβ₀) K₀) (hR : R ∈ (M.extend _ hK₀).carrier)
    (hRω : ∀ a ∈ R, a ⊆ ZFSet.omega)
    (h : ∀ y ∈ (M.extend _ hK₀).carrier, y ⊆ ZFSet.omega → y ∈ R) (α : ZFSet.{u}) :
    β₀ ⊆ α → ∀ hα : B.Index α, ∀ G, ∀ hG : IsGeneric (B.poset hα) G, B.res G β₀ = K₀ →
      ∀ x ∈ (M.extend _ hG).carrier, x ⊆ ZFSet.omega → Traced (M.extend _ hG).carrier R x := by
  induction α using ZFSet.inductionOn with | _ α ih
  intro hs hα G hG hGK x hx hxω
  have hαo := B.index_ordinal hα
  have h0o := B.index_ordinal hβ₀
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  by_cases he : β₀ = α
  · subst he
    obtain rfl : G = K₀ := (res_self hα hG).symm.trans hGK
    refine ⟨{x}, singleton_mem hx, isCountableIn_of_finite (singleton_mem hx)
      (Set.Subsingleton.finite fun a ha b hb ↦ (ZFSet.mem_singleton.mp ha).trans
        (ZFSet.mem_singleton.mp hb).symm), fun c hc ↦ ?_, fun a _ hax ↦
          ⟨x, ZFSet.mem_singleton.mpr rfl, hax⟩⟩
    obtain rfl := ZFSet.mem_singleton.mp hc
    exact ⟨h _ hx hxω, fun _ h ↦ h⟩
  have h0α : β₀ ∈ α := by
    rcases h0o.mem_trichotomous hαo with h | h | h
    exacts [h, (he h).elim, (ZFSet.mem_irrefl _ (hs h)).elim]
  -- The induction hypothesis for the restriction of `G`.
  have ih' (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β)) :
      ∀ y ∈ (M.extend _ hK).carrier, y ⊆ ZFSet.omega → Traced (M.extend _ hK).carrier R y :=
    ih β hβ h0 (B.index_of_mem hα hβ) _ hK ((res_res (B.index_of_mem hα hβ) hβ₀ h0).trans hGK)
  -- No new subsets of `ω` since an earlier stage.
  have hnn (β : ZFSet.{u}) (hβ : β ∈ α) (h0 : β₀ ⊆ β)
      (hK : IsGeneric (B.poset (B.index_of_mem hα hβ)) (B.res G β))
      (hn : x ∈ (M.extend _ hK).carrier) : Traced (M.extend _ hG).carrier R x :=
    (ih' β hβ h0 hK x hn hxω).mono
      (extend_mono hα (B.index_of_mem hα hβ) (B.subset_of_mem hα hβ) hG hK)
  rcases B.index_cases hα with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
  · exact (ZFSet.notMem_empty _ h0α).elim
  · have h0β : β₀ ⊆ β := by
      rcases ZFSet.mem_insert_iff.mp h0α with rfl | h
      exacts [fun _ h ↦ h, (B.index_ordinal (B.index_lt hβ)).isTransitive _ h]
    have hK := res_generic hα (B.index_lt hβ) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hG
    have hm := ZFSet.mem_insert β β
    by_cases hgood : B.Good β
    · rcases hB β hβ hgood _ hK with ht | hS
      · exact traced_succ hβ hgood hG hK ht (fsIter_extend_subset B.mem B.func
          (B.index_lt hβ) hβ₀ h0β hK₀ hK ((res_res (B.index_lt hβ) hβ₀ h0β).trans hGK) hR) hRω
          (ih' β hm h0β hK) hx
      · exact hnn β hm h0β hK (no_new_settles hβ hgood hG hK hω hS hx hxω)
    · exact hnn β hm h0β hK (no_new_bad hβ hgood hG hK hω hx hxω)
  · subst hGK
    by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
    · obtain ⟨β, hβ, hK, hxK⟩ := no_new_limit hα h0 hlim hω (fun _ h ↦ h) hno hG hω
        isCountableIn_omega hx hxω
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hβ) h0o with h1 | rfl | h1
      · refine hnn β₀ h0α (fun _ h ↦ h) hK₀ (fsIter_extend_subset B.mem B.func hβ₀
          (B.index_of_mem hα hβ) (h0o.isTransitive _ h1) hK hK₀
          (res_res hβ₀ (B.index_of_mem hα hβ) (h0o.isTransitive _ h1)) hxK)
      · exact hnn β h0α (fun _ h ↦ h) hK hxK
      · exact hnn β hβ ((hαo.mem hβ).isTransitive _ h1) hK hxK
    · push Not at hno
      obtain ⟨K, hK, hKc, hKα, hcof⟩ := hno
      exact traced_limit hα h0 hlim h0α hK hKc hKα hcof hG hK₀ hR hRω ih' hx

/-- The set `x` belongs to the extension by the stage `α` if and only if it is given by a relation
of the ground model between conditions and numbers and the members of the generic filter with
support in `α`. -/
private theorem row_iff (hα : α ∈ aleph2In M.carrier) (hG : IsGeneric (B.poset B.index_top) G)
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α)) {x : ZFSet.{u}}
    (hx : x ⊆ ZFSet.omega) :
    (∃ N ∈ powersetIn M.carrier (ZFSet.prod (B.poset B.index_top).P ZFSet.omega),
      ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ p ∈ genericSet (B.poset B.index_top) G,
        dom p ⊆ α ∧ ZFSet.pair p n ∈ N) ↔ x ∈ (M.extend _ hK).carrier := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hαi := B.index_lt hα
  have hs := B.subset_of_mem B.index_top hα
  have hE := prod_mem (B.poset B.index_top).P_mem hω
  have hMK : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have hres {p : ZFSet.{u}} : p ∈ B.res G α ↔ p ∈ G ∧ dom p ⊆ α := by
    have h1 (hp : p ∈ G) := mem_fsDomain_iff_dom_subset (p := p) (B.index_mem hαi)
      (B.index_mem B.index_top) hs
    exact ⟨fun h ↦ ⟨h.1, ((h1 h.1).mp h.2).2⟩, fun h ↦ ⟨h.1, (h1 h.1).mpr ⟨hG.subset h.1, h.2⟩⟩⟩
  have he (N n : ZFSet.{u}) : (∃ p ∈ genericSet (B.poset B.index_top) G,
      dom p ⊆ α ∧ ZFSet.pair p n ∈ N) ↔
        ∃ p ∈ genericSet (B.poset hαi) (B.res G α), ZFSet.pair p n ∈ N := exists_congr fun p ↦ by
    rw [mem_genericSet hK.subset, mem_genericSet hG.subset, hres, and_assoc]
  simp only [he]
  constructor
  · rintro ⟨N, hN, h⟩
    have hN' := hMK ((mem_powersetIn hE).mp hN).1
    have hg : genericSet (B.poset hαi) (B.res G α) ∈ (M.extend _ hK).carrier :=
      genericSet_mem_genericExtension _ hK.toIsFilter
    have hxe : x = ZFSet.sep (fun n ↦ ∃ p ∈ genericSet (B.poset hαi) (B.res G α),
        ZFSet.pair p n ∈ N) ZFSet.omega := by
      ext n
      rw [ZFSet.mem_sep]
      exact ⟨fun hn ↦ ⟨hx hn, (h n (hx hn)).mp hn⟩, fun hn ↦ (h n hn.1).mpr hn.2⟩
    rw [hxe]
    exact sep_mem_of_definable (by zfdef) (hMK hω)
  · intro hxK
    obtain ⟨F, hF, -, h⟩ := exists_decisions M _ hK hxK hω
    refine ⟨F ∩ ZFSet.prod (B.poset B.index_top).P ZFSet.omega, (mem_powersetIn hE).mpr
      ⟨inter_mem hF hE, fun z hz ↦ (ZFSet.mem_inter.mp hz).2⟩, fun n hn ↦ (h n hn).trans ?_⟩
    refine exists_congr fun p ↦ ?_
    rw [mem_genericSet hK.subset, ZFSet.mem_inter, ZFSet.pair_mem_prod]
    exact ⟨fun h ↦ ⟨h.1, h.2, hG.subset h.1.1, hn⟩, fun h ↦ ⟨h.1, h.2.1⟩⟩

/-- **The filtration of an iteration.** Consider a finite support iteration of length `ω₂` of ccc
orders of size at most `ℵ₁` over a model of CH. The iterands either have countable traces or add
no subset of `ω`. In the extension the subsets of `ω` have a filtration of length `ω₂` with
countable traces. -/
theorem TraceSteps.tracedFiltrationIn (hCH : CHIn M.carrier) (hB : B.TraceSteps)
    (hG : IsGeneric (B.poset B.index_top) G) : TracedFiltrationIn (M.extend _ hG).carrier := by
  let P := B.poset B.index_top
  let V := (M.extend P hG).carrier
  let κ := aleph2In M.carrier
  have hκ : κ ∈ M.carrier := aleph2In_mem
  have hκo : ZFSet.IsOrdinal κ := isOrdinal_aleph2In
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have h1 : aleph1In V = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have h2 : aleph2In V = κ := ccc_aleph2In_eq M P hccc hG
  let g := genericSet P G
  have hg : g ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  let E := powersetIn M.carrier (ZFSet.prod P.P ZFSet.omega)
  have hE : E ∈ V := hsub (powersetIn_mem (prod_mem P.P_mem hω))
  have hκV : κ ∈ V := hsub hκ
  have hωV : ZFSet.omega.{u} ∈ V := hsub hω
  let R := powersetIn V ZFSet.omega
  have hR : R ∈ V := powersetIn_mem hωV
  have hstage {β : ZFSet.{u}} (hβ : β ∈ κ) : IsGeneric (B.poset (B.index_lt hβ)) (B.res G β) :=
    res_generic B.index_top (B.index_lt hβ) (hκo.isTransitive _ hβ) hG
  have hmono {β : ZFSet.{u}} (hβ : β ∈ κ) : (M.extend _ (hstage hβ)).carrier ⊆ V :=
    extend_mono B.index_top (B.index_lt hβ) (hκo.isTransitive _ hβ) hG (hstage hβ)
  let A := ZFSet.sep (fun z ↦ ∃ α ∈ κ, ∃ x ∈ R, z = ZFSet.pair α x ∧ ∃ N ∈ E,
    ∀ n ∈ ZFSet.omega, n ∈ x ↔ ∃ p ∈ g, dom p ⊆ α ∧ ZFSet.pair p n ∈ N) (ZFSet.prod κ R)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hκV hR)
  have hAm {α x : ZFSet.{u}} (hα : α ∈ κ) (hx : x ∈ R) :
      ZFSet.pair α x ∈ A ↔ x ∈ (M.extend _ (hstage hα)).carrier := by
    rw [← row_iff hα hG (hstage hα) ((mem_powersetIn hωV).mp hx).2]
    constructor
    · intro h
      obtain ⟨-, α', -, x', -, he, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hx⟩, α, hα, x, hx, rfl, h⟩
  have hle {β γ : ZFSet.{u}} (hβ : β ∈ κ) (hγ : γ ∈ κ) (h : β ⊆ γ) :
      (M.extend _ (hstage hβ)).carrier ⊆ (M.extend _ (hstage hγ)).carrier :=
    fsIter_extend_subset B.mem B.func (B.index_lt hγ) (B.index_lt hβ) h (hstage hβ) (hstage hγ)
      (res_res (B.index_lt hγ) (B.index_lt hβ) h)
  -- The rows, and countable sets of traces for them.
  let Z (α : ZFSet.{u}) (hα : α ∈ κ) := powersetIn (M.extend _ (hstage hα)).carrier ZFSet.omega
  have hZm {α a : ZFSet.{u}} (hα : α ∈ κ) :
      a ∈ Z α hα ↔ a ∈ (M.extend _ (hstage hα)).carrier ∧ a ⊆ ZFSet.omega :=
    mem_powersetIn omega_mem
  have hZA {α a : ZFSet.{u}} (hα : α ∈ κ) : a ∈ Z α hα ↔ a ∈ R ∧ ZFSet.pair α a ∈ A := by
    rw [hZm hα]
    constructor
    · intro h
      have ha : a ∈ R := (mem_powersetIn hωV).mpr ⟨hmono hα h.1, h.2⟩
      exact ⟨ha, (hAm hα ha).mpr h.1⟩
    · exact fun ⟨ha, h⟩ ↦ ⟨(hAm hα ha).mp h, ((mem_powersetIn hωV).mp ha).2⟩
  have htr {α x : ZFSet.{u}} (hα : α ∈ κ) (hx : x ∈ R) : Traced V (Z α hα) x :=
    have hxm := (mem_powersetIn hωV).mp hx
    traced_extend hB (B.index_lt hα) (hstage hα) (powersetIn_mem omega_mem)
      (fun a ha ↦ ((hZm hα).mp ha).2) (fun y hy hyω ↦ (hZm hα).mpr ⟨hy, hyω⟩) κ
      (hκo.isTransitive _ hα) B.index_top G hG rfl x hxm.1 hxm.2
  change TracedFiltrationIn V
  unfold TracedFiltrationIn
  rw [h1, h2]
  refine ⟨A, hA, ⟨fun β hβ α hα x hx h ↦ ?_, fun x hx ↦ ?_⟩, fun α hα ↦ ?_, fun α hα x hx ↦ ?_⟩
  · have hακ := hκo.isTransitive _ hβ hα
    exact (hAm hβ hx).mpr (hle hακ hβ ((hκo.mem hβ).isTransitive _ hα) ((hAm hακ hx).mp h))
  · have hxm := (mem_powersetIn hωV).mp hx
    obtain ⟨γ, hγ, h⟩ := exists_stage_forall hG [x] fun Y hY ↦ by
      obtain rfl := List.mem_singleton.mp hY
      exact ⟨hxm.1, _, hω, hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1), hxm.2⟩
    exact ⟨γ, hγ, (hAm hγ hx).mpr (h (hstage hγ) x (List.mem_singleton.mpr rfl))⟩
  · have hch := B.chIn_stage hCH hα (hstage hα)
    have h3 := B.aleph1_stage (B.index_lt hα) (hstage hα)
    unfold CHIn at hch
    rw [h3] at hch
    exact ⟨Z α hα, hmono hα (powersetIn_mem omega_mem), hch.in_larger_model (hmono hα),
      fun x hx ↦ ((hZA hα).trans (and_iff_right hx)).symm⟩
  · have hαi := B.index_lt hα
    have hαo := B.index_ordinal hαi
    have hακ {β : ZFSet.{u}} (hβ : β ∈ α) : β ∈ κ := hκo.isTransitive _ hα hβ
    -- A countable cofinal set of earlier stages.
    have hcof (J : ZFSet.{u}) (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J) (hJα : J ⊆ α)
        (hc : ∀ β ∈ α, ∃ j ∈ J, β ⊆ j) :
        ∃ C ∈ V, HasInjectionIn V C ZFSet.omega ∧ IsTraceBase R A α x C := by
      have hxV := ((mem_powersetIn hωV).mp hx).1
      let Q (j D : ZFSet.{u}) : Prop := (∀ c ∈ D, c ∈ R ∧ ZFSet.pair j c ∈ A ∧ c ⊆ x) ∧
        ∀ a ∈ R, ZFSet.pair j a ∈ A → a ⊆ x → ∃ c ∈ D, a ⊆ c
      have hQ : Definable2 V Q := by
        dsimp only [Q]
        zfdef
      obtain ⟨C, hC, hCc, hCR, h3, h4⟩ := exists_union hR (hsub hJ) (hJc.in_larger_model hsub) hQ
        fun j hj ↦ by
          have hjκ := hακ (hJα hj)
          obtain ⟨D, hD, hDc, h3, h4⟩ := htr hjκ hx
          exact ⟨D, hD, hDc, fun c hc ↦ ((hZA hjκ).mp (h3 c hc).1).1,
            fun c hc ↦ ⟨((hZA hjκ).mp (h3 c hc).1).1, ((hZA hjκ).mp (h3 c hc).1).2, (h3 c hc).2⟩,
            fun a ha hja hax ↦ h4 a ((hZA hjκ).mpr ⟨ha, hja⟩) hax⟩
      refine ⟨C, hC, hCc, fun c hc ↦ ?_, fun β hβ a ha hβa hax ↦ ?_⟩
      · obtain ⟨j, hj, D, hD, hcD⟩ := h3 c hc
        obtain ⟨h5, h6, h7⟩ := hD.1 c hcD
        exact ⟨h5, h7, j, hJα hj, h6⟩
      · obtain ⟨j, hj, hβj⟩ := hc β hβ
        have hjκ := hακ (hJα hj)
        obtain ⟨D, hD, hDC⟩ := h4 j hj
        obtain ⟨c, hc, hac⟩ := hD.2 a ha
          ((hAm hjκ ha).mpr (hle (hακ hβ) hjκ hβj ((hAm (hακ hβ) ha).mp hβa))) hax
        exact ⟨c, hDC hc, hac⟩
    rcases B.index_cases hαi with rfl | ⟨β, hβ, rfl⟩ | ⟨h0, hlim⟩
    · exact hcof ∅ (empty_mem _) (isCountableIn_of_finite (empty_mem _) (by simp))
        (fun _ h ↦ h) fun β hβ ↦ (ZFSet.notMem_empty _ hβ).elim
    · have hβM := singleton_mem (B.index_mem (B.index_lt hβ))
      refine hcof {β} hβM (isCountableIn_of_finite hβM (by simp)) (fun γ hγ ↦ ?_)
        fun γ hγ ↦ ⟨β, ZFSet.mem_singleton.mpr rfl, ?_⟩
      · exact ZFSet.mem_singleton.mp hγ ▸ ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        exacts [fun _ h ↦ h, (hκo.mem hβ).isTransitive _ h]
    · by_cases hno : ∀ K ∈ M.carrier, IsCountableIn M.carrier K → K ⊆ α → ∃ γ ∈ α, K ⊆ γ
      · -- Every subset of `ω` in the extension by `α` belongs to an earlier one.
        obtain ⟨C, hC, hCc, h3, h4⟩ := htr hα hx
        refine ⟨C, hC, hCc, fun c hc ↦ ?_, fun β hβ a ha hβa hax ↦ ?_⟩
        · obtain ⟨hcZ, hcx⟩ := h3 c hc
          obtain ⟨hcK, hcω⟩ := (hZm hα).mp hcZ
          have hcR := ((hZA hα).mp hcZ).1
          obtain ⟨β, hβ, hK, hcβ⟩ := no_new_limit hαi h0 hlim hω (fun _ h ↦ h) hno (hstage hα) hω
            isCountableIn_omega hcK hcω
          have hβα := B.subset_of_mem hαi hβ
          have hβi := B.index_lt (hακ hβ)
          exact ⟨hcR, hcx, β, hβ, (hAm (hακ hβ) hcR).mpr (fsIter_extend_subset B.mem B.func hβi hβi
            (fun _ h ↦ h) hK (hstage (hακ hβ)) ((res_res hβi hβi fun _ h ↦ h).trans
              (res_res hαi hβi hβα).symm) hcβ)⟩
        · refine h4 a ((hZA hα).mpr ⟨ha, (hAm hα ha).mpr ?_⟩) hax
          exact hle (hακ hβ) hα (B.subset_of_mem hαi hβ) ((hAm (hακ hβ) ha).mp hβa)
      · push Not at hno
        obtain ⟨K, hK, hKc, hKα, hKcof⟩ := hno
        refine hcof K hK hKc hKα fun γ hγ ↦ ?_
        obtain ⟨β, hβ, hβγ⟩ : ∃ β ∈ K, β ∉ γ := by
          by_contra! h
          exact hKcof γ hγ h
        refine ⟨β, hβ, ?_⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous (hαo.mem hγ) (hαo.mem (hKα hβ)) with h | rfl | h
        exacts [(hαo.mem (hKα hβ)).isTransitive _ h, fun _ h ↦ h, (hβγ h).elim]

/-- The original colouring hypothesis implies the trace hypothesis on each active stage. -/
theorem tracedFiltrationIn (hCH : CHIn M.carrier) (hB : B.Mild ZFSet.omega)
    (hG : IsGeneric (B.poset B.index_top) G) : TracedFiltrationIn (M.extend _ hG).carrier := by
  refine TraceSteps.tracedFiltrationIn hCH ?_ hG
  intro β hβ hg K hk
  rcases hB _ hβ hg _ hk with ⟨c, hc, hcol⟩ | hset
  · left
    have htr := ((fsIter_isPreorder_iff M B.mem B.func (B.index_lt hβ)
      (name_mem hβ)).mp hg.1 _ hk).2.2
    have hw := ccc_aleph1In_eq M _ (fsIter_hasCCC M B.mem B.func _ (B.index_lt hβ)) hk
    rw [← hw] at hcol ⊢
    exact hcol.countableTraces hc htr
  exact .inr hset

end Book

end TopologyByExample.Forcing
