/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BModelsGeneric
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A forcing criterion for universal Baireness

A dense family of decisions for a name for a real is required to apply to
filters generic over small submodels, whenever the real they produce belongs
to the original model. One parameter suffices uniformly for the whole family.
Conversely the criterion on finite sequence posets yields Baire approximations
for all continuous tests.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.UniversalBaire

open TransitiveModel

open Elementary

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {L A G f O D I x : ZFSet.{u}}

/-- A common parameter allows each decision below p to be used over
submodels containing that parameter and p. -/
def FilterDecisions (Q : ForcingPoset V) (L A : ZFSet.{u}) : Prop :=
  ∃ z ∈ V, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧ ∃ side : Prop,
    ∀ (N K : Set ZFSet.{u}), ClosedUnderLookup N → z ∈ N → p ∈ N → MeetsBelow Q N K →
      q ∈ K → ∀ r ∈ omegaFunsIn V, Reads L K r → (r ∈ A ↔ side)

private theorem Advice.select (h : Advice Q L A G f O D) :
    ∃ e ∈ V, ∀ p ∈ Q.P, ∃ x ∈ inputs Q, ∃ n ∈ ZFSet.omega, apply e p = ZFSet.pair x n ∧
      Q.Le (position G x n) p ∧ ∃ side : Prop, Decides (inputs Q) O x n side := by
  have hx := inputs_mem Q
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hg := ((mem_funsIn hx hx).mp h.paths).1
  have ho := ((mem_powersetIn hx).mp h.opens).1
  let R (p a : ZFSet.{u}) := ∃ x ∈ inputs Q, ∃ n ∈ ZFSet.omega,
    a = ZFSet.pair x n ∧ Q.Le (position G x n) p ∧
      (Inside (inputs Q) O x n ∨ ∀ y ∈ inputs Q, Same n x y → y ∉ O)
  have hd : Definable2 V R := by unfold R Inside Same position; zfdef [definable_le Q]
  obtain ⟨e, he, -, hsel⟩ := exists_selector_of_definable Q.P_mem (prod_mem hx hw) hd
    (fun p hp ↦ by
      obtain ⟨x, hx, n, hn, hle, side, hs⟩ := h.decisions_dense hp
      refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, rfl, hle, ?_⟩
      by_cases h : side
      · exact .inl fun _ hy he ↦ (hs _ hy he).mpr h
      exact .inr fun _ hy he hh ↦ h ((hs _ hy he).mp hh))
  refine ⟨e, he, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, n, hn, h, hle, hs⟩ := hsel p hp
  refine ⟨x, hx, n, hn, h, hle, ?_⟩
  rcases hs with h | h
  · exact ⟨True, fun _ hy he ↦ iff_true_intro (h _ hy he)⟩
  exact ⟨False, fun _ hy he ↦ iff_false_intro (h _ hy he)⟩

/-- Universal Baireness provides dense decisions for every forcing and
every table recording a name for a real. -/
theorem UniversalIn.decisions (h : UniversalIn V A) (hl : DigitTable Q L) :
    FilterDecisions Q L A := by
  obtain ⟨G, f, O, D, ha⟩ := h.advice hl
  obtain ⟨U, T, ht⟩ := ha.refinements
  obtain ⟨e, he, hsel⟩ := ha.select
  have hg := ((mem_funsIn (inputs_mem Q) (inputs_mem Q)).mp ha.paths).1
  refine ⟨_, pair_mem (pair_mem hg he) (pair_mem ht.sets ht.choices), fun p hp ↦ ?_⟩
  obtain ⟨x, hx, n, hn, hxp, hle, side, hd⟩ := hsel p hp
  refine ⟨_, hle.mem_left, hle, side, fun N K hc hz hpn hk hq r hr hread ↦ ?_⟩
  obtain ⟨hg, he⟩ := hc.unpair (hc.unpair hz).1
  obtain ⟨hu, ht'⟩ := hc.unpair (hc.unpair hz).2
  have hxn := (hc.unpair (show ZFSet.pair x n ∈ N from hxp ▸ hc.lookup he hpn)).1
  exact ha.correct_filter ht hc hk hread hr hg hu ht' hx hxn hn hq hd

/-- A continuous function on a power of I is read by a table on finite
sequences over I. Uninhabited cylinders are assigned the digit zero. -/
theorem BranchContinuous.digits (hI : I ∈ V)
    (hf : f ∈ funsIn V (branches V I) (omegaFunsIn V))
    (h : BranchContinuous (branches V I) f) :
    ∃ L, DigitTable (prefixPoset hI) L ∧
      ∀ x ∈ branches V I, Reads L (prefixFilter I x) (apply f x) := by
  have hx := branches_mem hI
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have he : (∅ : ZFSet.{u}) ∈ V := empty_mem _
  have hs := finSeqs_mem_of_mem hI
  obtain ⟨hfv, hff⟩ := (mem_funsIn hx omegaFunsIn_mem).mp hf
  let R (s n i : ZFSet.{u}) := (∀ x ∈ branches V I, s ⊆ x → i = apply (apply f x) n) ∧
    ((¬ ∃ x ∈ branches V I, s ⊆ x) → i = ∅)
  have hd : Definable3 V R := by unfold R; zfdef
  let L := ZFSet.sep (fun z ↦ ∃ s ∈ finSeqs I, ∃ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega,
    z = ZFSet.pair s (ZFSet.pair n i) ∧ R s n i)
    (ZFSet.prod (finSeqs I) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hv : L ∈ V := sep_mem_of_definable (by zfdef [hd]) (prod_mem hs (prod_mem hw hw))
  have hm {s n i} (h : ZFSet.pair s (ZFSet.pair n i) ∈ L) : R s n i := by
    obtain ⟨-, _, -, _, -, _, -, e, hr⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, e'⟩ := ZFSet.pair_inj.mp e
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
    exact hr
  have hin {s n i} (hs : s ∈ finSeqs I) (hn : n ∈ ZFSet.omega) (hi : i ∈ ZFSet.omega)
      (hr : R s n i) : ZFSet.pair s (ZFSet.pair n i) ∈ L :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩⟩,
      s, hs, n, hn, i, hi, rfl, hr⟩
  refine ⟨L, ⟨hv, ?_, ?_⟩, fun x hx _ hs _ _ _ _ hl ↦ (hm hl).1 x hx hs.2⟩
  · intro n hn s hs
    by_cases hx : ∃ x ∈ branches V I, s ⊆ x
    · obtain ⟨x, hx, hsx⟩ := hx
      have hxf := ((mem_branches hI).mp hx).2
      obtain ⟨m, hm, hsm⟩ := prefix_of_subset hxf hs hsx
      obtain ⟨k, hk, hc⟩ := h x hx n hn
      obtain ⟨l, hl, hml, hkl⟩ := common_bound hm hk
      have ht := prefix_mem hxf hl
      have hst : s ⊆ restrict x l := by
        rw [hsm]
        intro p hp
        obtain ⟨hp, i, hi, a, rfl⟩ := mem_restrict.mp hp
        exact pair_mem_restrict.mpr ⟨hp, hml hi⟩
      have hi := apply_mem_codomain (mem_omegaFunsIn.mp (apply_mem_codomain hff hx)).2 hn
      refine ⟨_, ht, (prefixPoset_le hI).mpr ⟨ht, hs, hst⟩, _, hi, hin ht hn hi ⟨?_, ?_⟩⟩
      · exact fun y hy hty ↦ hc y hy
          (((prefix_same hxf ((mem_branches hI).mp hy).2 hl).mpr hty).mono hkl)
      exact fun he ↦ (he ⟨x, hx, fun _ hz ↦ (mem_restrict.mp hz).1⟩).elim
    exact ⟨s, hs, .refl hs, _, ZFSet.omega_zero, hin hs hn ZFSet.omega_zero
      ⟨fun x h hsx ↦ (hx ⟨x, h, hsx⟩).elim, fun _ ↦ rfl⟩⟩
  intro s _ n _ i _ j _ hi hj
  by_cases h : ∃ x ∈ branches V I, s ⊆ x
  · obtain ⟨x, hx, hsx⟩ := h
    exact ((hm hi).1 x hx hsx).trans ((hm hj).1 x hx hsx).symm
  exact ((hm hi).2 h).trans ((hm hj).2 h).symm

/-- The dense decisions criterion suffices even when restricted to the
forcing of finite sequences on each test alphabet. -/
theorem universal_of_prefix_decisions (ha : A ∈ V)
    (h : ∀ I, ∀ hI : I ∈ V, ∀ L, DigitTable (prefixPoset hI) L →
      FilterDecisions (prefixPoset hI) L A) : UniversalIn V A := by
  intro I hI f hf hcont
  let Q := prefixPoset hI
  obtain ⟨L, hl, hread⟩ := hcont.digits hI hf
  obtain ⟨z, hz, hd⟩ := h I hI L hl
  let B := insert z ({Q.P, Q.le} : ZFSet.{u})
  have hb : B ∈ V := insert_mem hz (upair_mem Q.P_mem Q.le_mem)
  have hc : IsCountableIn V B := isCountableIn_insert hz (upair_mem Q.P_mem Q.le_mem)
    (isCountableIn_upair Q.P_mem Q.le_mem)
  obtain ⟨θ, ht, hr, hw, hθ⟩ := exists_regular_uncountable_cardinal_with (insert_mem hI hb)
  have hs : HThetaSize V θ := ⟨ht, hr, hw⟩
  have hi : I ∈ HThetaSpace V θ := hs.down hθ (ZFSet.mem_insert _ _)
  have hbs : B ⊆ heredCardLtIn V θ := fun _ h ↦ hs.down hθ (ZFSet.mem_insert_of_mem _ h)
  obtain ⟨hfv, hff⟩ := (mem_funsIn (branches_mem hI) omegaFunsIn_mem).mp hf
  refine baire_of_generic_decisions hs hi hb hbs hc hfv ha fun s hseq ↦ ?_
  obtain ⟨t, ht, hle, side, hside⟩ := hd s hseq
  refine ⟨t, ht, ((prefixPoset_le hI).mp hle).2.2, side, fun N hn hbN hs y hy hty hg ↦ ?_⟩
  have hpN : Q.P ∈ N := hbN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (.inl rfl)))
  have hlN : Q.le ∈ N := hbN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (.inr rfl)))
  exact hside _ _ (.elem hn.toElemModel) (hbN (ZFSet.mem_insert _ _)) hs
    (.of_elem_generic hn.toElemModel hpN hlN hg) ⟨ht, hty⟩ _ (apply_mem_codomain hff hy)
    (hread y hy)

/-- Universal Baireness is equivalent to the filter criterion for all tables. -/
theorem universal_iff_decisions (ha : A ∈ V) :
    UniversalIn V A ↔ ∀ (Q : ForcingPoset V) L, DigitTable Q L → FilterDecisions Q L A :=
  ⟨fun h _ _ hl ↦ h.decisions hl,
    fun h ↦ universal_of_prefix_decisions ha fun _ hI ↦ h (prefixPoset hI)⟩

assert_standard_axioms universal_iff_decisions
assert_standard_axioms baire_of_generic_decisions

end TopologyByExample.Forcing.UniversalBaire
