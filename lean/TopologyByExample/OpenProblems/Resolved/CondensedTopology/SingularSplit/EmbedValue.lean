/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectProduct
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.DecodeMove
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Values of small codes in a larger extension

A code over a smaller alphabet names conditions of the product in two extensions, one contained in
the other, with generic filters which agree on the small codes. The value is the same in both. A
countable set of reals named by a small code belongs to the small extension, because it consists
of the graphs which are read from the code and the small filter.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms SplitModel.Decode Project
open SplitModel.TraceFamily Forcing.OpenSplit

section Names

variable {V₀ : Set ZFSet.{u}} [TransitiveModel V₀] {g g' t K : ZFSet.{u}}

theorem names_congr (h : ∀ n z, Has g t n z ↔ Has g' t n z) (hK : Names g t K) :
    Names g' t K := by
  have hg {n x : ZFSet.{u}} (hx : Graph g t n x) : Graph g' t n x :=
    ⟨hx.1, fun z hz ↦ (hx.2 z hz).trans (h n z)⟩
  refine ⟨hK.1, fun n hn z hz hh ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨x, hx, h'⟩ := hK.2.1 n hn z hz ((h n z).2 hh)
    exact ⟨x, hx, hg h'⟩
  · obtain ⟨h1, n, hn, h'⟩ := hK.2.2 x hx
    exact ⟨h1, n, hn, hg h'⟩

/-- A named set of graphs belongs to the model of the filter and it is countable there. -/
theorem names_mem (hg : g ∈ V₀) (ht : t ∈ V₀) (hK : Names g t K) :
    K ∈ V₀ ∧ IsCountableIn V₀ K := by
  have hω : ZFSet.omega.{u} ∈ V₀ := omega_mem
  have h2 : zfNat.{u} 2 ∈ V₀ := zfNat_two_mem
  have hQ : ZFSet.prod ZFSet.omega (zfNat 2) ∈ V₀ := prod_mem hω h2
  have hd : Definable2 V₀ fun x n ↦ Graph g t n x := by
    unfold Graph Has
    zfdef
  have he : ZFSet.sep (fun x ↦ x ≠ ∅ ∧ ∃ n ∈ ZFSet.omega, Graph g t n x)
      (powersetIn V₀ (ZFSet.prod ZFSet.omega (zfNat 2))) = K := by
    ext x
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, hne, n, hn, hx⟩
      obtain ⟨z, hz⟩ := (ZFSet.eq_empty_or_nonempty x).resolve_left hne
      obtain ⟨y, hy, h'⟩ := hK.2.1 n hn z (hx.1 hz) ((hx.2 z (hx.1 hz)).1 hz)
      exact hx.unique h' ▸ hy
    · intro hx
      obtain ⟨hne, n, hn, h'⟩ := hK.2.2 x hx
      have hxV : x ∈ V₀ := by
        have : x = ZFSet.sep (Has g t n) (ZFSet.prod ZFSet.omega (zfNat 2)) :=
          ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.2 ⟨h'.1 hz, (h'.2 z (h'.1 hz)).1 hz⟩,
            fun hz ↦ (h'.2 z (ZFSet.mem_sep.1 hz).1).2 (ZFSet.mem_sep.1 hz).2⟩
        rw [this]
        have hnV := trans hω hn
        refine sep_mem_of_definable ?_ hQ
        unfold Has
        zfdef
      exact ⟨(mem_powersetIn hQ).2 ⟨hxV, h'.1⟩, hne, n, hn, h'⟩
  have hKV : K ∈ V₀ := by
    rw [← he]
    refine sep_mem_of_definable ?_ (powersetIn_mem hQ)
    zfdef [hd]
  refine ⟨hKV, ?_⟩
  obtain ⟨f, hf, hfun, hfs⟩ := exists_selector_of_definable hKV hω hd fun x hx ↦
    (hK.2.2 x hx).2
  refine ⟨f, hf, hfun, fun x hx y hy n _ h1 h2 ↦ ?_⟩
  have hff := isFunction_of_isFunc hfun
  have h3 := hfs x hx
  have h4 := hfs y hy
  rw [apply_eq_of_mem hff h1] at h3
  rw [apply_eq_of_mem hff h2] at h4
  exact h3.unique h4

end Names

/-- A promise of a large family which is a countable set of the small model is a promise of the
small family. -/
theorem promise_down {V₀ V : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V]
    {X C L₀ T₀ L T K a : ZFSet.{u}} (h : Inside V₀ V X C L₀ T₀ L T) (ha : a ∈ L₀)
    (hK : K ∈ apply T a) (hKV : K ∈ V₀) (hc : IsCountableIn V₀ K) : K ∈ apply T₀ a := by
  obtain ⟨⟨-, h1⟩, -, h2⟩ := h.large a ha K hK
  have hs : K ⊆ cantorRealsIn V₀ := fun x hx ↦
    mem_cantorRealsIn.2 ⟨trans hKV hx, (mem_cantorRealsIn.1 (h1 hx)).2⟩
  rw [h.small a ha]
  exact mem_family.2 ⟨⟨hKV, hs⟩, hc, fun x hx hn ↦ h2 x (h.reals hx) hn, h.trace a ha K hK⟩

/-- The codes over the alphabet of a set of indices and a set of labels. -/
abbrev codes (M : Set ZFSet.{u}) [TransitiveModel M] (I₀ L₀ : ZFSet.{u}) : ZFSet.{u} :=
  Syntax.W M (alphabet (aleph1In M) I₀ L₀)

section Codes

variable {M V₀ V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V₀] [TransitiveModel V]
  {I₀ L₀ L X C T₀ T Y₀ Y g₀ g t u v w p q K E F : ZFSet.{u}}

/-- An element of a code which is not an atom is a code. -/
theorem code_down (hI₀ : I₀ ∈ M) (hL₀ : L₀ ∈ M) (hw : w ∈ codes M I₀ L₀)
    (hz : ∅ ∉ w) : w ⊆ codes M I₀ L₀ :=
  Syntax.subset_of_not_atom (alphabet_mem aleph1In_mem hI₀ hL₀) hw fun h ↦ hz (atom_zero h)

/-- The label of a small code is a small label. -/
theorem label_down (hI₀ : I₀ ∈ M) (hL₀ : L₀ ∈ M) {i : ZFSet.{u}}
    (h : label (aleph1In M) i ∈ codes M I₀ L₀) : i ∈ L₀ := by
  have hA := alphabet_mem aleph1In_mem hI₀ hL₀
  rcases Syntax.cases_mem hA h with hm | ⟨hc, -⟩
  · exact (mem_label isOrdinal_aleph1In).1 hm
  · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
      (trans (Syntax.W_mem hA) h) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hc)).elim

/-- Small codes read the same graphs from two filters which agree on the small codes. -/
theorem names_iff (hI₀ : I₀ ∈ M) (hL₀ : L₀ ∈ M)
    (hg : ∀ p ∈ codes M I₀ L₀, p ∈ g ↔ p ∈ g₀) (ht : t ∈ codes M I₀ L₀) :
    Names g t K ↔ Names g₀ t K := by
  have hA := alphabet_mem aleph1In_mem hI₀ hL₀
  have key (h0 : ∅ ∉ t) (n z : ZFSet.{u}) : Has g t n z ↔ Has g₀ t n z := by
    refine exists_congr fun p ↦ and_congr_left fun hp ↦ hg p ?_
    exact (pair_down hA (large hI₀ hL₀) (code_down hI₀ hL₀ ht h0 hp)).1
  exact ⟨fun h ↦ names_congr (key h.1) h, fun h ↦ names_congr (fun n z ↦ (key h.1 n z).symm) h⟩

variable (hI₀ : I₀ ∈ M) (hL₀ : L₀ ∈ M) (hM : M ⊆ V₀) (h : Inside V₀ V X C L₀ T₀ L T)
  (hg₀ : g₀ ∈ V₀) (hg : ∀ p ∈ codes M I₀ L₀, p ∈ g ↔ p ∈ g₀)

include hI₀ hL₀ h hg

/-- Values of items in the small extension are values in the large extension. -/
theorem item_up (hu : u ∈ codes M I₀ L₀) (hi : Item V₀ (aleph1In M) L₀ g₀ u v) :
    Item V (aleph1In M) L g u v := by
  have hA := alphabet_mem aleph1In_mem hI₀ hL₀
  have hlg := large hI₀ hL₀
  obtain ⟨i, hi, x, hx, y, hy, rfl, rfl, a, ha, E, hE, F, hF, rfl, rfl, h1, h2⟩ := hi
  have hEw := (pair_down hA hlg (pair_down hA hlg hu).2).2
  have hE0 : ∅ ∉ E := fun h0 ↦ by
    obtain ⟨_, _, n, _, t, _, K, _, he, _⟩ := h1 _ h0
    exact pair_ne _ _ he.symm
  have key {e f : ZFSet.{u}} (he : e ∈ E) (hl : Leaf V₀ g₀ e f) : Leaf V g e f := by
    obtain ⟨n, hn, t, ht, K, hK, he', hf, hN⟩ := hl
    have hew : e ∈ codes M I₀ L₀ := code_down hI₀ hL₀ hEw hE0 he
    rw [he'] at hew
    have htw : t ∈ codes M I₀ L₀ := (pair_down hA hlg hew).2
    exact ⟨n, hn, t, h.model ht, K, h.model hK, he', hf, (names_iff hI₀ hL₀ hg htw).2 hN⟩
  exact ⟨i, h.labels hi, _, h.model hx, _, h.model hy, rfl, rfl, a, h.model ha, E, h.model hE, F,
    h.model hF, rfl, rfl, fun e he ↦ let ⟨f, hf, hl⟩ := h1 e he; ⟨f, hf, key he hl⟩,
    fun f hf ↦ let ⟨e, he, hl⟩ := h2 f hf; ⟨e, he, key he hl⟩⟩

include hM hg₀

omit [TransitiveModel V] h in
/-- An item of the large extension whose code is small is an item of the small extension, if its
list of promises is finite. -/
theorem item_down (hu : u ∈ codes M I₀ L₀) (hi : Item V (aleph1In M) L g u v)
    (hfin : ∀ i a F, v = ZFSet.pair i (ZFSet.pair a F) → Set.Finite {z | z ∈ F}) :
    Item V₀ (aleph1In M) L₀ g₀ u v ∧ ∀ i a F, v = ZFSet.pair i (ZFSet.pair a F) →
      i ∈ L₀ ∧ ∀ n K, ZFSet.pair n K ∈ F → K ∈ V₀ ∧ IsCountableIn V₀ K := by
  have hA := alphabet_mem aleph1In_mem hI₀ hL₀
  have hlg := large hI₀ hL₀
  have hWV {x : ZFSet.{u}} (hx : x ∈ codes M I₀ L₀) : x ∈ V₀ := hM (trans (Syntax.W_mem hA) hx)
  obtain ⟨i, hi, x, hx, y, hy, rfl, rfl, a, ha, E, hE, F, hF, rfl, rfl, h1, h2⟩ := hi
  have hi₀ := label_down hI₀ hL₀ (pair_down hA hlg hu).1
  have hEw := (pair_down hA hlg (pair_down hA hlg hu).2).2
  have haV := hWV (pair_down hA hlg (pair_down hA hlg hu).2).1
  have hE0 : ∅ ∉ E := fun h0 ↦ by
    obtain ⟨_, _, n, _, t, _, K, _, he, _⟩ := h1 _ h0
    exact pair_ne _ _ he.symm
  have key {e f : ZFSet.{u}} (he : e ∈ E) (hl : Leaf V g e f) : Leaf V₀ g₀ e f ∧ f ∈ V₀ ∧
      ∀ n K, f = ZFSet.pair n K → K ∈ V₀ ∧ IsCountableIn V₀ K := by
    obtain ⟨n, hn, t, ht, K, hK, he', hf, hN⟩ := hl
    have hew : e ∈ codes M I₀ L₀ := code_down hI₀ hL₀ hEw hE0 he
    rw [he'] at hew
    have htw : t ∈ codes M I₀ L₀ := (pair_down hA hlg hew).2
    have hN₀ : Names g₀ t K := (names_iff hI₀ hL₀ hg htw).1 hN
    have hKV := names_mem hg₀ (hWV htw) hN₀
    refine ⟨⟨n, hn, t, hWV htw, K, hKV.1, he', hf, hN₀⟩,
      hf.symm ▸ pair_mem (trans omega_mem hn) hKV.1, fun n' K' he ↦ ?_⟩
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.1 (hf.symm.trans he)
    exact hKV
  have hFV (f : ZFSet.{u}) (hf : f ∈ F) : f ∈ V₀ := by
    obtain ⟨e, he, hl⟩ := h2 f hf
    exact (key he hl).2.1
  have hFm : F ∈ V₀ := by
    obtain ⟨F', hF', -, he⟩ := exists_isFiniteIn_of_finite (M := V₀) (hfin i a F rfl) hFV
    exact (ZFSet.ext he : F' = F) ▸ hF'
  have hyV := pair_mem haV hFm
  refine ⟨⟨i, hi₀, _, hWV (pair_down hA hlg hu).2, _, hyV, rfl, rfl, a, haV, E, hWV hEw, F, hFm,
    rfl, rfl, fun e he ↦ let ⟨f, hf, hl⟩ := h1 e he; ⟨f, hf, (key he hl).1⟩,
    fun f hf ↦ let ⟨e, he, hl⟩ := h2 f hf; ⟨e, he, (key he hl).1⟩⟩, fun j b F' he ↦ ?_⟩
  obtain ⟨hij, he⟩ := ZFSet.pair_inj.1 he
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.1 he
  refine ⟨hij ▸ hi₀, fun n K hK ↦ ?_⟩
  obtain ⟨e, he, hl⟩ := h2 _ hK
  exact (key he hl).2.2 n K rfl

/-- **Small codes keep their values.** -/
theorem value_up (hL₀V : L₀ ∈ V₀) (hT₀ : T₀ ∈ V₀) (hf₀ : ZFSet.IsFunc L₀ Y₀ T₀) (hLV : L ∈ V)
    (hT : T ∈ V) (hf : ZFSet.IsFunc L Y T) (hw : w ∈ codes M I₀ L₀)
    (hp : Value V₀ (aleph1In M) L₀ g₀ T₀ w p) : Value V (aleph1In M) L g T w p := by
  have hA := alphabet_mem aleph1In_mem hI₀ hL₀
  rcases hp with ⟨⟨h1, h2⟩, h3⟩ | ⟨rfl, hn⟩
  · have hw0 : ∅ ∉ w := fun h0 ↦ by
      obtain ⟨_, _, _, _, _, _, _, _, he, _⟩ := h1 _ h0
      exact pair_ne _ _ he.symm
    have hs := code_down hI₀ hL₀ hw hw0
    exact .inl ⟨⟨fun u hu ↦ let ⟨v, hv, hi⟩ := h1 u hu; ⟨v, hv, item_up hI₀ hL₀ h hg (hs hu) hi⟩,
      fun v hv ↦ let ⟨u, hu, hi⟩ := h2 v hv; ⟨u, hu, item_up hI₀ hL₀ h hg (hs hu) hi⟩⟩,
      (Factor.legal_iff hLV hT hf).2 (h.mem_product (hI₀ := hL₀V) (hT₀ := hT₀) (hf₀ := hf₀)
        ((Factor.legal_iff hL₀V hT₀ hf₀).1 h3))⟩
  refine .inr ⟨rfl, fun ⟨q, hq, ⟨h1, h2⟩, h3, h4, h5⟩ ↦ hn ?_⟩
  have hw0 : ∅ ∉ w := fun h0 ↦ by
    obtain ⟨_, _, _, _, _, _, _, _, he, _⟩ := h1 _ h0
    exact pair_ne _ _ he.symm
  have hs := code_down hI₀ hL₀ hw hw0
  have hcond (i : ZFSet.{u}) (a F : ZFSet.{u}) (hi : ZFSet.pair i (ZFSet.pair a F) ∈ q) :
      i ∈ L ∧ ZFSet.pair a F ∈ Factor.conditions V (apply T i) := by
    have := h5 i (mem_dom.2 ⟨_, hi⟩)
    rwa [apply_eq_of_mem h4 hi] at this
  have hfin (i a F : ZFSet.{u}) (hi : ZFSet.pair i (ZFSet.pair a F) ∈ q) :
      Set.Finite {z | z ∈ F} :=
    finite_of_mem_finSubsetsIn (prod_mem omega_mem (Factor.entry_mem hT i))
      (Factor.mem_conditions.1 (hcond i a F hi).2).2.1
  have key {u v : ZFSet.{u}} (hu : u ∈ w) (hv : v ∈ q) (hi : Item V (aleph1In M) L g u v) :=
    item_down hI₀ hL₀ hM hg₀ hg (hs hu) hi fun i a F he ↦ hfin i a F (he ▸ hv)
  have hqV : q ∈ V₀ := by
    obtain ⟨q', hq', -, he⟩ := exists_isFiniteIn_of_finite (M := V₀) h3.finite fun v hv ↦ by
      obtain ⟨u, hu, hi⟩ := h2 v hv
      obtain ⟨i, hiL, -, -, y, hy, -, rfl, -⟩ := (key hu hv hi).1
      exact pair_mem (TransitiveModel.trans hL₀V hiL) hy
    exact (ZFSet.ext he : q' = q) ▸ hq'
  refine ⟨q, hqV, ⟨fun u hu ↦ let ⟨v, hv, hi⟩ := h1 u hu; ⟨v, hv, (key hu hv hi).1⟩,
    fun v hv ↦ let ⟨u, hu, hi⟩ := h2 v hv; ⟨u, hu, (key hu hv hi).1⟩⟩,
    isFiniteIn_of_finite hqV h3.finite, h4, fun i hi ↦ ?_⟩
  have hiq := pair_apply_mem h4 hi
  obtain ⟨u, hu, hit⟩ := h2 _ hiq
  obtain ⟨⟨j, -, x, -, y, -, -, he, a, -, E, -, F, -, -, rfl, -⟩, hk⟩ := key hu hiq hit
  have he := (ZFSet.pair_inj.1 he).2
  rw [he] at hiq hk ⊢
  obtain ⟨hi₀, hk⟩ := hk i a F rfl
  refine ⟨hi₀, ?_⟩
  obtain ⟨ha, hF, hv⟩ := Factor.mem_conditions.1 (hcond i a F hiq).2
  have hFs := (mem_finSubsetsIn_iff (prod_mem omega_mem (Factor.entry_mem hT i))).1 hF
  have hF₀ : F ∈ sepB V₀ (apply T₀ i) :=
    mem_finSubsetsIn_of_finite (prod_mem omega_mem (Factor.entry_mem hT₀ i)) hFs.2 fun z hz ↦ by
      obtain ⟨n, hn, K, hK, rfl⟩ := ZFSet.mem_prod.1 (hFs.1 hz)
      obtain ⟨h1, h2⟩ := hk n K hz
      exact ZFSet.pair_mem_prod.2 ⟨hn, promise_down h hi₀ hK h1 h2⟩
  exact Factor.mem_conditions.2 ⟨stems V₀ V ▸ ha, hF₀, (h.apart_iff hi₀ hF₀ hT₀).1 hv⟩

end Codes

assert_standard_axioms value_up

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed
