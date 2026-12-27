/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Unbounded
import TopologyByExample.Forcing.Combinatorics.ClubIntersections
import TopologyByExample.Forcing.Combinatorics.Scales
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Bounds in the ground model for functions in a finite support iteration

Suppose that no iterand of a finite support iteration adds an unbounded function from `ω` to `ω`.
The iteration adds Cohen reals, so it adds unbounded functions. But if the continuum hypothesis
holds in the ground model, then for each new function `g` there is a function `b` in the ground
model which eventually dominates each `f` in the ground model that is eventually dominated by `g`.

Let `s η`, for `η < ω₁`, be an increasing dominating sequence in the ground model. The statement
says that for each `g` there is `ξ` such that for `η > ξ` no `f` which is not dominated by `s η` is
dominated by `g`. This is an instance of `EventuallyHits`.

* `AddsNoUnbounded`: each name for a function has densely many conditions which force a bound.
* `AddsNoUnbounded.exists_bound`: for a ccc order one function bounds the named function modulo
  finite sets below all conditions.
* `FSFrame.exists_ground_bound`: the theorem on iterations.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CanjarIteration

/-- Let `Y` be a table which is decreasing for the order `R` on `W`, and relates densely many
conditions to a pair `(n, v)`, for each `n`. Then below each condition there is a condition `θ` with
a function `f` in the model such that `θ` forces some `v < f n` with `(n, v)` in the named set, for
all `n`. -/
@[expose] def AddsNoUnbounded (N : Set ZFSet.{u}) [TransitiveModel N] (W R : ZFSet.{u}) : Prop :=
  ∀ Y ∈ N, Y ⊆ ZFSet.prod W (ZFSet.prod ZFSet.omega ZFSet.omega) →
    (∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ R → ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y) →
    (∀ ζ ∈ W, ∀ n ∈ ZFSet.omega.{u}, ∃ ζ', ZFSet.pair ζ' ζ ∈ R ∧ ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair ζ' (ZFSet.pair n v) ∈ Y) →
    ∀ ζ ∈ W, ∃ θ, ZFSet.pair θ ζ ∈ R ∧ ∃ f ∈ omegaFunsIn N, ∀ n ∈ ZFSet.omega.{u},
      ∀ ζ', ZFSet.pair ζ' θ ∈ R → ∃ ζ'', ZFSet.pair ζ'' ζ' ∈ R ∧ ∃ v ∈ apply f n,
        ZFSet.pair ζ'' (ZFSet.pair n v) ∈ Y

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- For a ccc order which adds no unbounded functions, one function in the model bounds the named
function modulo finite sets below all conditions. -/
theorem AddsNoUnbounded.exists_bound {Q : ForcingPoset N} (h : AddsNoUnbounded N Q.P Q.le)
    (hQ : HasCCC N Q) {Y : ZFSet.{u}} (hY : Y ∈ N)
    (hYs : Y ⊆ ZFSet.prod Q.P (ZFSet.prod ZFSet.omega ZFSet.omega))
    (hYd : ∀ ζ ζ' i, ZFSet.pair ζ' ζ ∈ Q.le → ZFSet.pair ζ i ∈ Y → ZFSet.pair ζ' i ∈ Y)
    (hYl : ∀ ζ ∈ Q.P, ∀ n ∈ ZFSet.omega.{u}, ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧
      ∃ v ∈ ZFSet.omega.{u}, ZFSet.pair ζ' (ZFSet.pair n v) ∈ Y) :
    ∃ f ∈ omegaFunsIn N, ∀ ζ ∈ Q.P, ∃ m ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, m ⊆ n →
      ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧ ∃ v ∈ apply f n, ZFSet.pair ζ' (ZFSet.pair n v) ∈ Y := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : omegaFunsIn N ∈ N := omegaFunsIn_mem
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hl {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ Q.le) := ZFSet.pair_mem_prod.mp (Q.le_subset h)
  have hv {f n b : ZFSet.{u}} (hf : f ∈ omegaFunsIn N) (hn : n ∈ ZFSet.omega.{u}) :
      ZFSet.pair n b ∈ f ↔ apply f n = b := by
    have hf' := (mem_omegaFunsIn.mp hf).2
    exact ⟨apply_eq_of_mem (isFunction_of_isFunc hf'), fun h ↦ h ▸ pair_apply_mem
      (isFunction_of_isFunc hf') ((dom_eq_of_isFunc hf').symm ▸ hn)⟩
  -- the conditions with a bound
  let B (θ f : ZFSet.{u}) : Prop := ∀ n ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
    ZFSet.pair n b ∈ f → ∀ ζ' ∈ Q.P, ZFSet.pair ζ' θ ∈ Q.le → ∃ ζ'' ∈ Q.P,
      ZFSet.pair ζ'' ζ' ∈ Q.le ∧ ∃ v ∈ b, ZFSet.pair ζ'' (ZFSet.pair n v) ∈ Y
  have hB : Definable2 N B := by zfdef
  let S := ZFSet.sep (fun θ ↦ ∃ f ∈ omegaFunsIn N, B θ f) Q.P
  have hS : S ∈ N := sep_mem_of_definable (by zfdef) hP
  obtain ⟨A, hA, hAS, hAm⟩ := exists_max_antichain_in_subset Q hS ZFSet.sep_subset
  obtain ⟨hAN, hAa⟩ := (mem_antichainsIn Q).mp hA
  obtain ⟨φ, hφ, hφf, hφs⟩ := exists_selector_of_definable hAN hF hB fun θ hθ ↦
    (ZFSet.mem_sep.mp (hAS hθ)).2
  let V := ZFSet.pairSep (fun θ i ↦ ∃ f ∈ omegaFunsIn N, ZFSet.pair θ f ∈ φ ∧ i ∈ f) A
    (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hV {θ n b : ZFSet.{u}} (hθ : θ ∈ A) (hn : n ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
      ZFSet.pair θ (ZFSet.pair n b) ∈ V ↔ apply (apply φ θ) n = b := by
    rw [← hv (apply_mem_codomain hφf hθ) hn]
    refine pair_mem_pairSep.trans ⟨fun ⟨_, _, f, _, h1, h2⟩ ↦ ?_, fun h ↦ ⟨hθ,
      ZFSet.pair_mem_prod.mpr ⟨hn, hb⟩, _, apply_mem_codomain hφf hθ, pair_apply_mem
        (isFunction_of_isFunc hφf) ((dom_eq_of_isFunc hφf).symm ▸ hθ), h⟩⟩
    rwa [apply_eq_of_mem (isFunction_of_isFunc hφf) h1]
  have hφv {θ n : ZFSet.{u}} (hθ : θ ∈ A) (hn : n ∈ ZFSet.omega.{u}) :
      apply (apply φ θ) n ∈ ZFSet.omega.{u} :=
    apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hφf hθ)).2 hn
  obtain ⟨g, hg, hgV⟩ := Scale.exists_above hAN (hQ A hAN hAa) (W := V)
    (pairSep_mem (by zfdef) hAN (prod_mem hw hw)) fun θ hθ n hn ↦
      ⟨_, hφv hθ hn, fun b hb h ↦ ((hV hθ hn hb).mp h).symm⟩
  refine ⟨g, hg, fun ζ hζ ↦ ?_⟩
  obtain ⟨θ, hθζ, f, hf, hfθ⟩ := h Y hY hYs hYd hYl ζ hζ
  have hθS : θ ∈ S := ZFSet.mem_sep.mpr ⟨(hl hθζ).1, f, hf, fun n hn b _ hb ζ' _ h ↦ by
    obtain ⟨ζ'', h1, v, hvb, h2⟩ := hfθ n hn ζ' h
    exact ⟨ζ'', (hl h1).1, h1, v, (hv hf hn).mp hb ▸ hvb, h2⟩⟩
  obtain ⟨k, hk, ρ, hρ, h1, h2⟩ := hAm θ hθS
  obtain ⟨m, hm, hmg⟩ := hgV k hk
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  have hgn := apply_mem_codomain (mem_omegaFunsIn.mp hg).2 hn
  obtain ⟨ζ', -, h3, v, hvb, h4⟩ := hφs k hk n hn _ (hφv hk hn)
    ((hv (apply_mem_codomain hφf hk) hn).mpr rfl) ρ hρ h2
  have hlt := hmg n hn hmn _ (hφv hk hn) ((hV hk hn (hφv hk hn)).mpr rfl) _ hgn
    ((hv hg hn).mpr rfl)
  exact ⟨ζ', Q.le_trans h3 (Q.le_trans h1 hθζ), v,
    (isOrdinal_omega.mem hgn).isTransitive _ hlt hvb, h4⟩

/-- A function which is not eventually dominated has arbitrarily large arguments with a larger
value. -/
private theorem exists_mem_of_not_eventuallyLe {f g m : ZFSet.{u}} (hf : f ∈ omegaFunsIn N)
    (hg : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) (h : ¬ EventuallyLe f g)
    (hm : m ∈ ZFSet.omega.{u}) : ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ apply g n ∈ apply f n := by
  by_contra! hno
  refine h ⟨m, hm, fun n hn hmn ↦ ?_⟩
  have h1 := isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn)
  have h2 := isOrdinal_omega.mem (apply_mem_codomain hg hn)
  rcases h1.mem_trichotomous h2 with h | h | h
  · exact h2.isTransitive _ h
  · exact h ▸ fun _ h ↦ h
  · exact (hno n hn hmn h).elim

section Bounds

variable {M : Set ZFSet.{u}} [TransitiveModel M] {s B L O E T : ZFSet.{u}}

/-- `N` keeps the tests if and only if for each function of `N`, from some point on, it does not
dominate the functions of `M` which are not dominated by the member of the sequence. -/
private theorem eventuallyHits_iff (hc : Columns B (omegaFunsIn M) L O E T)
    (hB : ∀ f ∈ omegaFunsIn M, ∀ n v, ZFSet.pair f (ZFSet.pair n v) ∈ B ↔
      n ∈ ZFSet.omega.{u} ∧ v ∈ apply f n)
    (hL : ∀ η ∈ O, ∀ f ∈ omegaFunsIn M, ZFSet.pair η f ∈ L ↔ ¬ EventuallyLe f (apply s η)) :
    EventuallyHits N (ZFSet.prod ZFSet.omega ZFSet.omega) E T O ↔ ∀ g ∈ omegaFunsIn N,
      ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → ∀ f ∈ omegaFunsIn M, EventuallyLe f g →
        EventuallyLe f (apply s η) := by
  constructor
  · intro h g hg
    obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨ξ, hξ, hs⟩ := h g hgN hgf.1 ((hc.total _).mpr fun n hn ↦
      ⟨_, apply_mem_codomain hgf hn, pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ hn)⟩)
    refine ⟨ξ, hξ, fun η hη hlt f hf ⟨m, hm, hfg⟩ ↦ ?_⟩
    by_contra hno
    obtain ⟨n, hn, hmn, v, -, hv, hvB⟩ :=
      (hc.hits _ η hη).mp (hs η hη hlt) f hf ((hL η hη f hf).mpr hno) m hm
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hv] at hvB
    exact ZFSet.mem_irrefl _ (hfg n hn hmn ((hB f hf _ _).mp hvB).2)
  · intro h D hD _ hl
    obtain ⟨d, hd, hdf, hdD⟩ := exists_selector_of_definable (M := N) (I := ZFSet.omega)
      (B := ZFSet.omega) (P := fun n v ↦ ZFSet.pair n v ∈ D) omega_mem omega_mem (by zfdef)
      ((hc.total _).mp hl)
    obtain ⟨ξ, hξ, hs⟩ := h d (mem_omegaFunsIn.mpr ⟨hd, hdf⟩)
    refine ⟨ξ, hξ, fun η hη hlt ↦ (hc.hits _ η hη).mpr fun f hf hηf m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, hlt⟩ := exists_mem_of_not_eventuallyLe hf hdf
      (fun h ↦ (hL η hη f hf).mp hηf (hs η hη hlt f hf h)) hm
    exact ⟨n, hn, hmn, _, apply_mem_codomain hdf hn, hdD n hn, (hB f hf _ _).mpr ⟨hn, hlt⟩⟩

private theorem hitsBelow (hc : Columns B (omegaFunsIn M) L O E T)
    (hB : ∀ f ∈ omegaFunsIn M, ∀ n v, ZFSet.pair f (ZFSet.pair n v) ∈ B ↔
      n ∈ ZFSet.omega.{u} ∧ v ∈ apply f n)
    (hL : ∀ η ∈ O, ∀ f ∈ omegaFunsIn M, ZFSet.pair η f ∈ L ↔ ¬ EventuallyLe f (apply s η))
    {Q : ForcingPoset N} (hQ : HasCCC N Q) (hb : AddsNoUnbounded N Q.P Q.le)
    (h : EventuallyHits N (ZFSet.prod ZFSet.omega ZFSet.omega) E T O) :
    HitsBelow N Q.P Q.le (ZFSet.prod ZFSet.omega ZFSet.omega) E T O := by
  intro Y hY hYs hYd hYl
  obtain ⟨g, hg, hgY⟩ := hb.exists_bound hQ hY hYs hYd fun ζ hζ n hn ↦ by
    obtain ⟨v, hv, ζ', h1, h2⟩ := (hc.total fun i ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧
      ZFSet.pair ζ' i ∈ Y).mp (fun e he ↦ by
        obtain ⟨ζ', h1, i, hi, h2⟩ := hYl ζ hζ e he
        exact ⟨i, hi, ζ', h1, h2⟩) n hn
    exact ⟨ζ', h1, v, hv, h2⟩
  obtain ⟨ξ, hξ, hs⟩ := (eventuallyHits_iff hc hB hL).mp h g hg
  refine ⟨ξ, hξ, fun η hη hlt a ha ζ hζ ↦ ?_⟩
  obtain ⟨k, hk, hkY⟩ := hgY ζ hζ
  obtain ⟨i, hi, ζ', h1, h2⟩ := (hc.hits (fun i ↦ ∃ ζ', ZFSet.pair ζ' ζ ∈ Q.le ∧
      ZFSet.pair ζ' i ∈ Y) η hη).mpr (fun f hf hηf m hm ↦ by
    obtain ⟨x, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, hn, hmn, hlt⟩ := exists_mem_of_not_eventuallyLe hf (mem_omegaFunsIn.mp hg).2
      (fun h ↦ (hL η hη f hf).mp hηf (hs η hη hlt f hf h)) (zfNat_mem_omega (max x y))
    obtain ⟨ζ', h1, v, hv, h2⟩ := hkY n hn ((zfNat_subset_iff.mpr (le_max_right x y)).trans hmn)
    have hfn := apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn
    have hvf := (isOrdinal_omega.mem hfn).isTransitive _ hlt hv
    exact ⟨n, hn, (zfNat_subset_iff.mpr (le_max_left x y)).trans hmn, v,
      isOrdinal_omega.isTransitive _ hfn hvf, ⟨ζ', h1, h2⟩, (hB f hf _ _).mpr ⟨hn, hvf⟩⟩) a ha
  exact ⟨ζ', h1, i, hi, h2⟩

end Bounds

/-- **Bounds in the ground model.** Let the continuum hypothesis hold in the ground model, and let
the iterands of a finite support iteration add no unbounded functions. For each function `g` in the
extension by a stage there is a function in the ground model which eventually dominates each
function of the ground model that is eventually dominated by `g`. -/
theorem FSFrame.exists_ground_bound {M : CTM.{u}} (I : FSFrame M.carrier) {book α : ZFSet.{u}}
    {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book} (hCH : CHIn M.carrier)
    (hccc : ∀ γ (hγ : γ ∈ insert I.L I.L), HasCCC M.carrier (I.poset book hb hbf γ hγ))
    (hstep : ∀ β, ∀ hβ : β ∈ I.L, I.Good β (I.le book β) (apply book β) →
      ∀ K, ∀ hK : IsGeneric (I.before hb hbf hβ) K, ∃ Q : ForcingPoset (M.extend _ hK).carrier,
        Q.P = I.W ∧ Q.le = I.eval (apply book β) (genericSet (I.before hb hbf hβ) K) ∧
          HasCCC (M.extend _ hK).carrier Q ∧ AddsNoUnbounded (M.extend _ hK).carrier Q.P Q.le)
    (hα : α ∈ insert I.L I.L) {G : Set ZFSet.{u}} (hG : IsGeneric (I.poset book hb hbf α hα) G)
    {g : ZFSet.{u}} (hg : g ∈ omegaFunsIn (M.extend _ hG).carrier) :
    ∃ b ∈ omegaFunsIn M.carrier, ∀ f ∈ omegaFunsIn M.carrier,
      EventuallyLe f g → EventuallyLe f b := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hF : omegaFunsIn M.carrier ∈ M.carrier := omegaFunsIn_mem
  have hww := prod_mem hw hw
  obtain ⟨s, hs, hsf, hsi, hsd⟩ := Scale.exists_scale hCH
  have hsF {η : ZFSet.{u}} (hη : η ∈ aleph1In M.carrier) := apply_mem_codomain hsf hη
  have hfn {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier) := (mem_omegaFunsIn.mp hf).2
  obtain ⟨E, hE, T, hT, hc⟩ := exists_columns (B := ZFSet.pairSep (fun f i ↦ ∃ n ∈ ZFSet.omega.{u},
      ∃ v ∈ ZFSet.omega.{u}, i = ZFSet.pair n v ∧ v ∈ apply f n) (omegaFunsIn M.carrier)
        (ZFSet.prod ZFSet.omega ZFSet.omega))
    (L := ZFSet.pairSep (fun η f ↦ ¬ EventuallyLe f (apply s η)) (aleph1In M.carrier)
      (omegaFunsIn M.carrier)) (pairSep_mem (by zfdef) hF hww) hF
    (pairSep_mem (by unfold EventuallyLe; zfdef) h1 hF) h1
  have hB (f) (hf : f ∈ omegaFunsIn M.carrier) (n v : ZFSet.{u}) :
      ZFSet.pair f (ZFSet.pair n v) ∈ ZFSet.pairSep (fun f i ↦ ∃ n ∈ ZFSet.omega.{u},
        ∃ v ∈ ZFSet.omega.{u}, i = ZFSet.pair n v ∧ v ∈ apply f n) (omegaFunsIn M.carrier)
          (ZFSet.prod ZFSet.omega ZFSet.omega) ↔ n ∈ ZFSet.omega.{u} ∧ v ∈ apply f n := by
    refine pair_mem_pairSep.trans ⟨?_, fun ⟨hn, hv⟩ ↦ ?_⟩
    · rintro ⟨-, -, n', hn, v', -, he, hv⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hn, hv⟩
    · have hvw := isOrdinal_omega.isTransitive _ (apply_mem_codomain (hfn hf) hn) hv
      exact ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hn, hvw⟩, n, hn, v, hvw, rfl, hv⟩
  have hL (η) (hη : η ∈ aleph1In M.carrier) (f) (hf : f ∈ omegaFunsIn M.carrier) :
      ZFSet.pair η f ∈ ZFSet.pairSep (fun η f ↦ ¬ EventuallyLe f (apply s η)) (aleph1In M.carrier)
        (omegaFunsIn M.carrier) ↔ ¬ EventuallyLe f (apply s η) :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hη, hf, h⟩⟩
  have h0 : EventuallyHits M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega) E T
      (aleph1In M.carrier) := (eventuallyHits_iff hc hB hL).mpr fun g hg ↦ by
    obtain ⟨ξ, hξ, hgξ⟩ := hsd g hg
    refine ⟨ξ, hξ, fun η hη hlt f _ hfg ↦ hfg.trans_of ((hgξ.eventuallyLe (hfn hg)
      (hfn (hsF hξ))).trans_of ((hsi η hη ξ hlt).eventuallyLe (hfn (hsF hξ)) (hfn (hsF hη))))⟩
  obtain ⟨ξ, hξ, hs⟩ := (eventuallyHits_iff hc hB hL).mp (I.eventuallyHits (ι := Unit) hα
    (fun γ hγ _ ↦ hccc γ hγ) hG hww (isCountableIn_prod hw hw isCountableIn_omega
      isCountableIn_omega) (fun _ ↦ hE) (fun _ ↦ hT) h1 isOrdinal_aleph1In (by
        rw [← ccc_aleph1In_eq M _ (hccc α hα) hG]
        exact fun K hK hc hs ↦ exists_bound_of_isCountableIn_aleph1 hK hs hc)
    (fun _ ↦ h0) (fun β hβ _ hgood hK h _ ↦ by
      obtain ⟨Q, hQP, hQl, hQ, hQb⟩ := hstep β hβ hgood _ hK
      rw [← hQl, ← hQP]
      exact hitsBelow hc hB hL hQ hQb (h ())) ()) g hg
  have hξ' := succ_mem_aleph1 hξ
  exact ⟨_, hsF hξ', fun f hf ↦ hs _ hξ' (ZFSet.mem_insert _ _) f hf⟩

end TopologyByExample.Forcing
