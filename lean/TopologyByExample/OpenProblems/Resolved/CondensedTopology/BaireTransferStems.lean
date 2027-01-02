/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferRanked
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsFilter
public import TopologyByExample.Forcing.HechlerIteration.Poset
import TopologyByExample.Forcing.HechlerIteration.Reals
import TopologyByExample.Forcing.Definability.Operations
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Dense stems over a filter generic for a submodel

Let `P` be a forcing order in a transitive model `W`, and consider pairs of a condition of `P` and
a stem of Hechler forcing. Suppose that every such pair, together with a total `P`-name for a
bound function, can be extended to a pair in `S` which respects the name. We show that stems in
`S` can be reached by conditions in a filter `K` from every stem and past every bound function,
even an external one, provided that `K` is generic over a submodel containing one parameter.

This is the successor step of a comparison of finite-support Hechler iterations in which the
filter for the initial part need not be generic over the whole model. Close `S` under adding a stem
whenever arbitrarily large one-step extensions are densely in the closure. A pair missing the
closure would give one name blocking every extension reaching `S`. The derivations of the closure
are followed inside the filter, using tables which the submodel can look up. The property of the
tables is expressed inside `W`, so that they can be chosen uniformly for many sets `S`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel UniversalBaire

variable {W : Set ZFSet.{u}} [TransitiveModel W] {P : ForcingPoset W}
  {S τ c c' u w φ : ZFSet.{u}}

/-- A name for a function from the finite sequences to the natural numbers, for the order `R` on
`A`: a set of triples of a sequence, a value and a condition, such that every condition has an
extension below a condition that decides a given value. -/
@[expose] def NameOn (A R τ : ZFSet.{u}) : Prop :=
  τ ⊆ ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) A ∧ ∀ v ∈ natSeqs.{u}, ∀ c ∈ A,
    ∃ d ∈ A, ZFSet.pair d c ∈ R ∧ ∃ t ∈ A, ZFSet.pair d t ∈ R ∧
      ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (ZFSet.pair v m) t ∈ τ

/-- The stem `w` extends `u`, and the condition `c` decides that the new values lie above the
values of the name `τ`. -/
@[expose] def FollowsOn (A R c w u τ : ZFSet.{u}) : Prop :=
  u ⊆ w ∧ ∀ v ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, u ⊆ v → snoc v j ⊆ w →
    ∃ m ∈ ZFSet.omega.{u}, m ⊆ j ∧ ∃ t ∈ A, ZFSet.pair c t ∈ R ∧
      ZFSet.pair (ZFSet.pair v m) t ∈ τ

/-- A name for a bound function for the conditions of `P`. -/
abbrev TotalName (P : ForcingPoset W) (τ : ZFSet.{u}) : Prop := NameOn P.P P.le τ

/-- The condition `c` decides that the new values of `w` lie above the values of `τ`. -/
abbrev Follows (P : ForcingPoset W) (c w u τ : ZFSet.{u}) : Prop := FollowsOn P.P P.le c w u τ

/-- Tables for reaching stems in `S`. The set `B` contains the pairs from which `S` is reached,
the function `g` chooses derivations with decreasing ranks `ρ`, the function `a` gives the
conditions which belong to `B` with a stem, and `b` gives the conditions which provide the next
step of a derivation above a given number. -/
@[expose] def StemTable (W : Set ZFSet.{u}) (A R S a b : ZFSet.{u}) : Prop :=
  ∃ B ∈ W, ∃ g ∈ W, ∃ ρ ∈ W, B ⊆ ZFSet.prod A natSeqs ∧ (∀ x ∈ B, apply g x ⊆ B) ∧
    (∀ x ∈ B, ∀ y ∈ apply g x, apply ρ y ∈ apply ρ x) ∧
    (∀ u ∈ natSeqs.{u}, apply a u ⊆ A ∧ (∀ d ∈ apply a u, ZFSet.pair d u ∈ B) ∧
      ∀ c ∈ A, ∃ d ∈ apply a u, ZFSet.pair d c ∈ R) ∧
    ∀ c ∈ A, ∀ u ∈ natSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair c u ∈ B →
      ZFSet.pair c u ∈ S ∨ apply b (ZFSet.pair (ZFSet.pair c u) n) ⊆ A ∧
      (∀ d ∈ apply b (ZFSet.pair (ZFSet.pair c u) n), ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧
        ZFSet.pair d (snoc u k) ∈ apply g (ZFSet.pair c u)) ∧
      ∀ c' ∈ A, ZFSet.pair c' c ∈ R →
        ∃ d ∈ apply b (ZFSet.pair (ZFSet.pair c u) n), ZFSet.pair d c' ∈ R

/-- Add a stem to the closure when arbitrarily large next values are densely available. -/
private def Rule (P : ForcingPoset W) (S C x : ZFSet.{u}) : Prop :=
  x ∈ S ∨ ∃ c ∈ P.P, ∃ u ∈ natSeqs.{u}, x = ZFSet.pair c u ∧ ∀ n ∈ ZFSet.omega.{u}, ∀ c' ∈ P.P,
    P.Le c' c → ∃ d ∈ P.P, P.Le d c' ∧ ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair d (snoc u k) ∈ C

private theorem definable_rule (hS : S ∈ W) : Definable2 W (Rule P S) := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hF : natSeqs.{u} ∈ W := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  unfold Rule snoc ForcingPoset.Le
  zfdef

/-- The closure is open in the first coordinate. -/
private theorem closure_down {B g ρ : ZFSet.{u}}
    (h : RankedClosure W (ZFSet.prod P.P natSeqs) (Rule P S) B g ρ)
    (hdown : ∀ c c' u, ZFSet.pair c u ∈ S → P.Le c' c → ZFSet.pair c' u ∈ S)
    (hm : ZFSet.pair c u ∈ B) (hle : P.Le c' c) : ZFSet.pair c' u ∈ B := by
  have hu := (ZFSet.pair_mem_prod.mp (h.sub hm)).2
  have hc' := hle.mem_left
  obtain ⟨hs, hr⟩ := h.premises _ hm
  refine h.step _ (apply_mem h.graph (trans h.mem hm)) hs _
    (ZFSet.pair_mem_prod.mpr ⟨hc', hu⟩) ?_
  rcases hr with hr | ⟨c₀, -, u₀, -, he, hr⟩
  · exact .inl (hdown _ _ _ hr hle)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact .inr ⟨c', hc', u, hu, rfl, fun n hn d hd hle' ↦ hr n hn d hd (hle'.trans hle)⟩

/-- A pair that cannot be extended into the closure is blocked by one total name. -/
private theorem exists_blocking_name {B g ρ : ZFSet.{u}}
    (h : RankedClosure W (ZFSet.prod P.P natSeqs) (Rule P S) B g ρ)
    (hdown : ∀ c c' u, ZFSet.pair c u ∈ S → P.Le c' c → ZFSet.pair c' u ∈ S) :
    ∃ τ ∈ W, TotalName P τ ∧ ∀ c ∈ P.P, ∀ u ∈ natSeqs.{u},
      (∀ c' ∈ P.P, P.Le c' c → ZFSet.pair c' u ∉ B) → ∀ w ∈ natSeqs.{u}, Follows P c w u τ →
        ZFSet.pair c w ∉ B := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hF : natSeqs.{u} ∈ W := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hB := h.mem
  let Avoid (c v : ZFSet.{u}) := ∀ c' ∈ P.P, P.Le c' c → ZFSet.pair c' v ∉ B
  let Q (x : ZFSet.{u}) := ∃ v ∈ natSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, ∃ t ∈ P.P,
    x = ZFSet.pair (ZFSet.pair v m) t ∧
      (ZFSet.pair t v ∈ B ∨ ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → Avoid t (snoc v k))
  have hQ : Definable1 W Q := by unfold Q Avoid snoc ForcingPoset.Le; zfdef
  let τ := ZFSet.sep Q (ZFSet.prod (ZFSet.prod natSeqs ZFSet.omega) P.P)
  have hτ {v m t : ZFSet.{u}} (ht : ZFSet.pair (ZFSet.pair v m) t ∈ τ) :
      ZFSet.pair t v ∈ B ∨ ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → Avoid t (snoc v k) := by
    obtain ⟨-, v', -, m', -, t', -, he, hh⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hh
  have hmem {v m t : ZFSet.{u}} (hv : v ∈ natSeqs) (hm : m ∈ ZFSet.omega) (ht : t ∈ P.P)
      (hh : ZFSet.pair t v ∈ B ∨ ∀ k ∈ ZFSet.omega.{u}, m ⊆ k → Avoid t (snoc v k)) :
      ZFSet.pair (ZFSet.pair v m) t ∈ τ :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hv, hm⟩, ht⟩,
      v, hv, m, hm, t, ht, rfl, hh⟩
  refine ⟨τ, sep_mem_of_definable hQ (prod_mem (prod_mem hF hw) hP), ⟨ZFSet.sep_subset, ?_⟩, ?_⟩
  · intro v hv c hc
    by_cases hv' : Avoid c v
    · have hn : ¬ Rule P S B (ZFSet.pair c v) := fun hr ↦
        hv' c hc (P.le_refl c hc) (h.step B hB (fun _ h ↦ h) _
          (ZFSet.pair_mem_prod.mpr ⟨hc, hv⟩) hr)
      have hn' : ¬ ∀ n ∈ ZFSet.omega.{u}, ∀ c' ∈ P.P, P.Le c' c → ∃ d ∈ P.P, P.Le d c' ∧
          ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair d (snoc v k) ∈ B := fun hh ↦
        hn (.inr ⟨c, hc, v, hv, rfl, hh⟩)
      push Not at hn'
      obtain ⟨n, hn, c', hc', hle, hh⟩ := hn'
      exact ⟨c', hc', hle, c', hc', P.le_refl c' hc', n, hn, hmem hv hn hc' (.inr
        fun k hk hnk d hd hle' ↦ hh d hd hle' k hk hnk)⟩
    · unfold Avoid at hv'
      push Not at hv'
      obtain ⟨c', hc', hle, hm⟩ := hv'
      exact ⟨c', hc', hle, c', hc', P.le_refl c' hc', ∅, ZFSet.omega_zero,
        hmem hv ZFSet.omega_zero hc' (.inl hm)⟩
  · intro c hc u hu hav w hw' hfol
    suffices ∀ w (_ : w ∈ natSeqs.{u}), u ⊆ w → (∀ v ∈ natSeqs.{u}, ∀ j ∈ ZFSet.omega.{u}, u ⊆ v →
        snoc v j ⊆ w → ∃ m ∈ ZFSet.omega.{u}, m ⊆ j ∧ ∃ t ∈ P.P, P.Le c t ∧
          ZFSet.pair (ZFSet.pair v m) t ∈ τ) → Avoid c w from
      this w hw' hfol.1 hfol.2 c hc (P.le_refl c hc)
    intro w hw'
    induction hw' using finSeqs_induction with
    | h0 =>
      intro hs _
      have he : u = ∅ := hs.antisymm (ZFSet.empty_subset _)
      exact he ▸ hav
    | hs r hr k hk ih =>
      intro hs hh
      rcases (subset_snoc_iff hu hr hk).mp hs with he | hur
      · exact he ▸ hav
      have hrav := ih hur fun v hv j hj huv hvj ↦ hh v hv j hj huv (hvj.trans (subset_snoc _ _))
      obtain ⟨m, hm, hmk, t, ht, hct, htτ⟩ := hh r hr k hk hur fun _ h ↦ h
      rcases hτ htτ with h' | h'
      · exact (hrav c hc (P.le_refl c hc) (closure_down h hdown h' hct)).elim
      exact fun d hd hle ↦ h' k hk hmk d hd (hle.trans hct)

/-- Tables exist when every condition, stem and total name can be extended into `S`. -/
theorem exists_stemTable (hS : S ∈ W) (hsub : S ⊆ ZFSet.prod P.P natSeqs)
    (hdown : ∀ c c' u, ZFSet.pair c u ∈ S → P.Le c' c → ZFSet.pair c' u ∈ S)
    (hd : ∀ c ∈ P.P, ∀ u ∈ natSeqs.{u}, ∀ τ ∈ W, TotalName P τ → ∃ c' ∈ P.P, P.Le c' c ∧
      ∃ w ∈ natSeqs.{u}, Follows P c' w u τ ∧ ZFSet.pair c' w ∈ S) :
    ∃ a ∈ W, ∃ b ∈ W, StemTable W P.P P.le S a b := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hF : natSeqs.{u} ∈ W := natSeqs_mem
  have hw : ZFSet.omega.{u} ∈ W := omega_mem
  have hI : ZFSet.prod P.P natSeqs ∈ W := prod_mem hP hF
  obtain ⟨B, g, ρ, h⟩ := exists_rankedClosure hI (definable_rule (P := P) hS)
  have hB := h.mem
  have hg := h.graph
  obtain ⟨τ, hτ, htot, hblock⟩ := exists_blocking_name h hdown
  have hdense (u) (hu : u ∈ natSeqs.{u}) (c) (hc : c ∈ P.P) :
      ∃ c' ∈ P.P, P.Le c' c ∧ ZFSet.pair c' u ∈ B := by
    by_contra! hn
    obtain ⟨c', hc', hle, w, hw', hf, hm⟩ := hd c hc u hu τ hτ htot
    exact hblock c' hc' u hu (fun d hd hle' ↦ hn d hd (hle'.trans hle)) w hw' hf
      (h.step ∅ (empty_mem W) (ZFSet.empty_subset _) _ (hsub hm) (.inl hm))
  obtain ⟨a, ha, haf, hav⟩ := exists_selector_of_definable hF (powersetIn_mem hP)
    (P := fun u D ↦ ∀ c ∈ P.P, c ∈ D ↔ ZFSet.pair c u ∈ B) (by zfdef) fun u hu ↦
      ⟨ZFSet.sep (fun c ↦ ZFSet.pair c u ∈ B) P.P, (mem_powersetIn hP).mpr
        ⟨sep_mem_of_definable (by have := trans hF hu; zfdef) hP, ZFSet.sep_subset⟩,
        fun c hc ↦ ZFSet.mem_sep.trans (and_iff_right hc)⟩
  let Q (x D : ZFSet.{u}) := ∀ d ∈ P.P, d ∈ D ↔ ∃ y ∈ ZFSet.prod P.P natSeqs, ∃ n ∈ ZFSet.omega.{u},
    x = ZFSet.pair y n ∧ ∃ c ∈ P.P, ∃ u ∈ natSeqs.{u}, y = ZFSet.pair c u ∧
      ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair d (snoc u k) ∈ apply g y
  have hQ : Definable2 W Q := by unfold Q snoc; zfdef
  obtain ⟨b, hb, hbf, hbv⟩ := exists_selector_of_definable (prod_mem hI hw) (powersetIn_mem hP) hQ
    fun x hx ↦ by
      have hx' := trans (prod_mem hI hw) hx
      refine ⟨ZFSet.sep (fun d ↦ ∃ y ∈ ZFSet.prod P.P natSeqs, ∃ n ∈ ZFSet.omega.{u},
        x = ZFSet.pair y n ∧ ∃ c ∈ P.P, ∃ u ∈ natSeqs.{u}, y = ZFSet.pair c u ∧
          ∃ k ∈ ZFSet.omega.{u}, n ⊆ k ∧ ZFSet.pair d (snoc u k) ∈ apply g y) P.P,
        (mem_powersetIn hP).mpr ⟨sep_mem_of_definable (by unfold snoc; zfdef) hP,
          ZFSet.sep_subset⟩, fun d hd ↦ ZFSet.mem_sep.trans (and_iff_right hd)⟩
  refine ⟨a, ha, b, hb, B, hB, g, hg, ρ, h.rank_mem, h.sub, fun x hx ↦ (h.premises x hx).1, h.rank,
    fun u hu ↦ ?_, fun c hc u hu n hn hx ↦ ?_⟩
  · have hDs := ((mem_powersetIn hP).mp (apply_mem_codomain haf hu)).2
    refine ⟨hDs, fun d hd ↦ (hav u hu d (hDs hd)).mp hd, fun c hc ↦ ?_⟩
    obtain ⟨d, hd, hle, hm⟩ := hdense u hu c hc
    exact ⟨d, (hav u hu d hd).mpr hm, hle⟩
  have hxn := ZFSet.pair_mem_prod.mpr ⟨h.sub hx, hn⟩
  have hDs := ((mem_powersetIn hP).mp (apply_mem_codomain hbf hxn)).2
  refine (h.premises _ hx).2.imp id fun ⟨c₀, _, u₀, _, he, hr⟩ ↦ ?_
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  refine ⟨hDs, fun d hd ↦ ?_, fun c' hc' hle ↦ ?_⟩
  · obtain ⟨y, -, n', -, he, c₁, -, u₁, -, he', hk⟩ := (hbv _ hxn d (hDs hd)).mp hd
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hk
  obtain ⟨d, hd, hdc, hk⟩ := hr n hn c' hc' hle
  exact ⟨d, (hbv _ hxn d hd).mpr ⟨_, h.sub hx, n, hn, rfl, c, hc, u, hu, rfl, hk⟩, hdc⟩

/-- Stems in `S` are reached by conditions in a filter generic over a submodel, from every stem
and past every bound function. The submodel is only required to contain the tables and to be
closed under looking up values of functions. -/
theorem StemTable.dense {a b : ZFSet.{u}} (h : StemTable W P.P P.le S a b) {N K : Set ZFSet.{u}}
    (hN : ClosedUnderLookup N) (hFN : ∀ u ∈ natSeqs.{u}, u ∈ N) (ha : a ∈ N) (hb : b ∈ N)
    (hK : ∀ p ∈ K, p ∈ N → ∀ E ∈ N, E ⊆ P.P → P.IsDenseBelow p E → ∃ q ∈ K, q ∈ N ∧ q ∈ E)
    (hne : ∃ c ∈ K, c ∈ N) {φ : ZFSet.{u}}
    (hφ : ZFSet.IsFunc natSeqs ZFSet.omega φ) {u : ZFSet.{u}} (hu : u ∈ natSeqs) :
    ∃ w ∈ natSeqs.{u}, ∃ c ∈ K, c ∈ N ∧ ZFSet.pair c w ∈ S ∧ HLe w φ u φ := by
  obtain ⟨B, -, g, -, ρ, -, hB, hg, hρ, hat, hbt⟩ := h
  let X (u : ZFSet.{u}) := ∃ w ∈ natSeqs.{u}, ∃ c ∈ K, c ∈ N ∧ ZFSet.pair c w ∈ S ∧ HLe w φ u φ
  have key : ∀ x ∈ B, ∀ c u, x = ZFSet.pair c u → c ∈ K → c ∈ N → X u := by
    refine induction_of_rank hg hρ _ fun x hx ih c u hxe hcK hcN ↦ ?_
    subst hxe
    obtain ⟨hc, hu⟩ := ZFSet.pair_mem_prod.mp (hB hx)
    have hn := apply_mem_codomain hφ hu
    rcases hbt c hc u hu _ hn hx with hr | ⟨hs, hk, hd⟩
    · exact ⟨u, hu, c, hcK, hcN, hr, .refl⟩
    obtain ⟨d, hdK, hdN, hdD⟩ := hK c hcK hcN _
      (hN.lookup hb (hN.pair (hN.pair hcN (hFN u hu)) (hN.nat hn))) hs hd
    obtain ⟨k, hk, hnk, hm⟩ := hk d hdD
    obtain ⟨w, hw', c₂, hcK', hcN', hS', hle⟩ := ih _ hm d _ rfl hdK hdN
    exact ⟨w, hw', c₂, hcK', hcN', hS', hle.trans (.step hu hk hnk) hw' (snoc_mem_finSeqs hu hk)⟩
  obtain ⟨c, hcK, hcN⟩ := hne
  obtain ⟨d, hdK, hdN, hdD⟩ := hK c hcK hcN _ (hN.lookup ha (hFN u hu)) (hat u hu).1
    fun c' hc' _ ↦ (hat u hu).2.2 c' hc'
  exact key _ ((hat u hu).2.1 d hdD) d u rfl hdK hdN

assert_standard_axioms exists_stemTable
assert_standard_axioms StemTable.dense

end TopologyByExample.Forcing.Hechler
