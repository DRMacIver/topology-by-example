/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofSubbaseMonotone
public import TopologyByExample.Axioms.Independence.PFA
import TopologyByExample.Forcing.ProperTreeAxiom.Ground
import TopologyByExample.Forcing.ProperTreeAxiom.Transfer
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.CohenSymmetry.Coding
import TopologyByExample.Forcing.Combinatorics.DiamondCH
import TopologyByExample.Forcing.CountablyClosed.AddSubsets
import TopologyByExample.Forcing.LargeCardinals.Ultrapower.Agreement
import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# Countable traces after adding subsets of the first uncountable ordinal

For TBE-OP-4830 use a supercompact ground and a number of coordinates exceeding
the size of the image of the supercompact cardinal under a fixed ultrapower.
Countable patterns of a row in the ultrapower reflect into the original table.

The first forcing gives the continuum hypothesis while preserving supercompactness
of κ. Fix the normal ultrapower j on the small subsets of κ. Add subsets of ω₁
using countable conditions, taking as many columns as the cardinal successor of
the ordinal j(κ). Every table on κ by κ in the extension has a nice name whose
support has size at most κ. Reindex its coordinates by a subset of κ and fill in
the rest, up to j(κ), with fresh coordinates. Restriction gives two generics,
one contained in the other. Read row κ of the image table using the larger one.
Any countable pattern from this row can be decided by a single condition. If it
failed on the ground table outside a countable set, a condition of the smaller
generic would prevent such a decision. That condition and the countable test
parameters are fixed by j, giving a contradiction by elementarity.

The argument follows the weak compactness construction in the informal draft
for TBE-OP-4830, using a larger cardinal hypothesis and additional coordinates.
It transfers a formula about conditions directly, without lifting an embedding
of the generic extensions. The syntax and coding lemmas adapt parts of the
FanSyntax and FanFaithful modules by Claude Opus 5.6 (Anthropic). The final
subbase argument adapts a previous partial proof by Codex.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

noncomputable section
namespace TopologyByExample.OpenProblems.Resolved.TbeOp4830
open Forcing Forcing.TransitiveModel

private abbrev Z := ZFSet.{0}
private abbrev two := zfNat.{0} 2

section

variable {M : Set Z} [TransitiveModel M] {A D e p q : Z}

private def bits (hA : A ∈ M) : ForcingPoset M :=
  supersetPoset (cntPartialFunsIn_mem hA (zfNat_mem 2))
    (empty_mem_cntPartialFunsIn hA (zfNat_mem 2)) fun _ _ ↦ ZFSet.empty_subset _

private theorem bit (hA : A ∈ M) :
    p ∈ (bits hA).P ↔ p ∈ M ∧ p ⊆ ZFSet.prod A two ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn hA (zfNat_mem 2)

private theorem ble (hA : A ∈ M) :
    (bits hA).Le p q ↔ p ∈ (bits hA).P ∧ q ∈ (bits hA).P ∧ q ⊆ p :=
  supersetPoset_le

private theorem bcompat (hA : A ∈ M) (hp : p ∈ (bits hA).P) (hq : q ∈ (bits hA).P)
    (h : ∀ x y z, ZFSet.pair x y ∈ p → ZFSet.pair x z ∈ q → y = z) :
    (bits hA).Compat p q :=
  compat_of_partial_functions omega_mem isCardinalIn_omega subset_rfl
    (bit hA) (ble hA) hp hq h

private theorem bclosed (hA : A ∈ M) : IsSigmaClosed M (bits hA) :=
  (ClosedBelow.of_partial_functions omega_mem isCardinalIn_omega subset_rfl
    (bit hA) (ble hA)).sigma omega_mem_aleph1In

private def Pull (e p q : Z) : Prop :=
  ∀ a b, ZFSet.pair a b ∈ q → ZFSet.pair (apply e a) b ∈ p

private theorem pull_def (he : e ∈ M) : Definable2 M (Pull e) := by
  have hd : Definable2 M (fun p q ↦ ∀ a ∈ M, ∀ b ∈ M,
      ZFSet.pair a b ∈ q → ZFSet.pair (apply e a) b ∈ p) := by zfdef
  refine hd.of_iff fun ρ hρ ↦ ⟨fun h a b hab ↦ ?_, fun h a _ b _ ↦ h a b⟩
  exact h a (of_pair_mem (trans (hρ 1) hab)).1 b (of_pair_mem (trans (hρ 1) hab)).2 hab

private theorem pull_exact (hA : A ∈ M) (hD : D ∈ M)
    (he : e ∈ M) (hi : IsInjection A D e) (hp : p ∈ (bits hD).P) :
    ∃ q ∈ (bits hA).P, Pull e p q ∧
      ∀ a ∈ A, ∀ b, ZFSet.pair (apply e a) b ∈ p → ZFSet.pair a b ∈ q := by
  obtain ⟨hpM, hsub, hf, hc⟩ := (bit hD).mp hp
  let q := ZFSet.pairSep (fun a b ↦ ZFSet.pair (apply e a) b ∈ p) A two
  have hq : q ∈ M := pairSep_mem (by zfdef) hA (zfNat_mem 2)
  have spec {a b} : ZFSet.pair a b ∈ q ↔ a ∈ A ∧ ZFSet.pair (apply e a) b ∈ p := by
    constructor
    · intro h
      obtain ⟨x, hx, y, _, eq, hm⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp eq
      exact ⟨hx, hm⟩
    · rintro ⟨ha, hb⟩
      exact ZFSet.mem_pairSep.mpr ⟨a, ha, b, (ZFSet.pair_mem_prod.mp (hsub hb)).2, rfl, hb⟩
  have qs : q ⊆ ZFSet.prod A two := by
    intro z hz
    obtain ⟨a, ha, b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  refine ⟨q, (bit hA).mpr ⟨hq, qs, ⟨?_, fun a b c hb hc ↦
    hf.2 _ _ _ (spec.mp hb).2 (spec.mp hc).2⟩, ?_⟩,
    fun _ _ h ↦ (spec.mp h).2, fun _ ha _ h ↦ spec.mpr ⟨ha, h⟩⟩
  · intro z hz
    obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (qs hz)
    exact ⟨a, b, rfl⟩
  refine isCountableIn_of_injective (dom_mem hq) (dom_mem hpM) hc
    (R := fun d a ↦ ZFSet.pair a d ∈ e) (by zfdef) ?_ ?_
  · intro a ha
    obtain ⟨b, hb⟩ := mem_dom.mp ha
    exact ⟨_, mem_dom.mpr ⟨b, (spec.mp hb).2⟩,
      pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ (spec.mp hb).1)⟩
  intro d _ a _ a' _ h h'
  exact hi.2 _ (ZFSet.pair_mem_prod.mp (hi.1.1 h)).1 _ (ZFSet.pair_mem_prod.mp
    (hi.1.1 h')).1 _ (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2 h h'

private theorem pull_sub (hA : A ∈ M) (hq : q ∈ (bits hA).P) {r : Z}
    (h : Pull e p q) (hr : ∀ a ∈ A, ∀ b, ZFSet.pair (apply e a) b ∈ p → ZFSet.pair a b ∈ r) :
    q ⊆ r := by
  intro z hz
  obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (((bit hA).mp hq).2.1 hz)
  exact hr a ha b (h a b hz)

private theorem pull_extend (hA : A ∈ M) (hD : D ∈ M) (he : e ∈ M) (hi : IsInjection A D e)
    (hp : p ∈ (bits hD).P) (hq : q ∈ (bits hA).P)
    (ha : ∀ a ∈ A, ∀ b, ZFSet.pair (apply e a) b ∈ p → ZFSet.pair a b ∈ q) :
    ∃ r ∈ (bits hD).P, (bits hD).Le r p ∧ Pull e r q := by
  obtain ⟨hqM, hs, hf, hc⟩ := (bit hA).mp hq
  let R (d b : Z) := ∃ a ∈ A, ZFSet.pair a d ∈ e ∧ ZFSet.pair a b ∈ q
  let u := ZFSet.pairSep R D two
  have hu : u ∈ M := pairSep_mem (by unfold R; zfdef) hD (zfNat_mem 2)
  have spec {d b} : ZFSet.pair d b ∈ u ↔ R d b := by
    unfold u; rw [pair_mem_pairSep]
    refine ⟨fun h ↦ h.2.2, fun h ↦ ?_⟩
    obtain ⟨a, _, had, hab⟩ := h
    exact ⟨(ZFSet.pair_mem_prod.mp (hi.1.1 had)).2, (ZFSet.pair_mem_prod.mp (hs hab)).2,
      a, (ZFSet.pair_mem_prod.mp (hs hab)).1, had, hab⟩
  have us : u ⊆ ZFSet.prod D two := by
    intro z hz
    obtain ⟨a, ha', b, hb, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha', hb⟩
  have huc : IsCountableIn M (dom u) := by
    refine isCountableIn_of_injective (dom_mem hu) (dom_mem hqM) hc
      (R := fun a d ↦ ZFSet.pair a d ∈ e) (by zfdef) ?_
      (fun a _ d _ d' _ h h' ↦ (isFunction_of_isFunc hi.1).2 _ _ _ h h')
    intro d hd
    obtain ⟨b, hb⟩ := mem_dom.mp hd
    obtain ⟨a, _, had, hab⟩ := spec.mp hb
    exact ⟨_, mem_dom.mpr ⟨_, hab⟩, had⟩
  have hu' : u ∈ (bits hD).P := by
    refine (bit hD).mpr ⟨hu, us, ⟨?_, ?_⟩, huc⟩
    · intro z hz
      obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (us hz)
      exact ⟨a, b, rfl⟩
    intro d b c hb hbc
    obtain ⟨a, h₁, h₂, h₃⟩ := spec.mp hb
    obtain ⟨a', h₄, h₅, h₆⟩ := spec.mp hbc
    obtain rfl := hi.2 _ h₁ _ h₄ _ (ZFSet.pair_mem_prod.mp (hi.1.1 h₂)).2 h₂ h₅
    exact hf.2 _ _ _ h₃ h₆
  obtain ⟨r, hr, hrp, hru⟩ := bcompat hD hp hu' (by
    intro d b c hb hbc
    obtain ⟨a, h₁, h₂, h₃⟩ := spec.mp hbc
    rw [← apply_eq_of_mem (isFunction_of_isFunc hi.1) h₂] at hb
    exact hf.2 _ _ _ (ha a h₁ b hb) h₃)
  refine ⟨r, hr, hrp, fun a b h ↦ ((ble hD).mp hru).2.2 (spec.mpr ?_)⟩
  have h₁ := (ZFSet.pair_mem_prod.mp (hs h)).1
  exact ⟨a, h₁, pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ h₁), h⟩

private def proj (hA : A ∈ M) (e : Z) (G : Set Z) :=
  {q | q ∈ (bits hA).P ∧ ∃ p ∈ G, Pull e p q}

private theorem generic_proj (hA : A ∈ M) (hD : D ∈ M) (he : e ∈ M) (hi : IsInjection A D e)
    {G : Set Z} (hG : IsGeneric (bits hD) G) : IsGeneric (bits hA) (proj hA e G) := by
  refine ⟨⟨fun _ h ↦ h.1, ⟨(bits hA).one_mem_P, _, hG.one_mem, fun _ _ h ↦
    (ZFSet.notMem_empty _ h).elim⟩, ?_, ?_⟩, ?_⟩
  · rintro u v ⟨_, p, hp, hu⟩ hv h
    exact ⟨hv, p, hp, fun a b h' ↦ hu a b (((ble hA).mp h).2.2 h')⟩
  · rintro u v ⟨hu, p, hp, hu'⟩ ⟨hv, q, hq, hv'⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    obtain ⟨s, hs, h₁, h₂⟩ := pull_exact hA hD he hi (hG.subset hr)
    exact ⟨s, ⟨hs, r, hr, h₁⟩, (ble hA).mpr ⟨hs, hu, pull_sub hA hu hu'
      (fun a ha b h ↦ h₂ a ha b (((ble hD).mp hrp).2.2 h))⟩,
      (ble hA).mpr ⟨hs, hv, pull_sub hA hv hv'
      (fun a ha b h ↦ h₂ a ha b (((ble hD).mp hrq).2.2 h))⟩⟩
  intro L hL hl
  have hP := (bits hA).P_mem
  have hd := pull_def he
  have hdef : Definable1 M (fun p ↦ ∃ q ∈ L, q ∈ (bits hA).P ∧ Pull e p q) := by zfdef [hd]
  obtain ⟨p, hp, ⟨q, hq, hq', h⟩, _⟩ :=
    hG.meets_definable_denseBelow hG.one_mem hdef (by
      intro p hp _
      obtain ⟨q, hq, _, hs⟩ := pull_exact hA hD he hi hp
      obtain ⟨u, hu, huq⟩ := hl q hq
      obtain ⟨r, hr, hrp, hru⟩ := pull_extend hA hD he hi hp huq.mem_left
        (fun a ha b h ↦ ((ble hA).mp huq).2.2 (hs a ha b h))
      exact ⟨r, hr, hrp, u, hu, huq.mem_left, hru⟩)
  exact ⟨q, ⟨hq', p, hp, h⟩, hq⟩

end
section
variable {M : Set Z} [TransitiveModel M] {κ J D S : Z}

private theorem extend_slots (hκ : κ ∈ M) (hJ : J ∈ M) (hD : D ∈ M)
    (ho : J.IsOrdinal) (hk : κ ⊆ J) (hw : ZFSet.omega ⊆ κ) (hl : ¬ HasInjectionIn M D J)
    (hS : S ∈ M) (hs : S ⊆ D) (hi : HasInjectionIn M S κ) :
    ∃ e ∈ M, IsInjection J D e ∧ ∀ d ∈ S, ∃ a ∈ κ, apply e a = d := by
  have hd := sdiff_mem hD hS
  have hI : HasInjectionIn M J (D \ S) := by
    refine hasInjectionIn_trans hJ (cardSuccIn_mem hJ) hd
      (hasInjectionIn_of_subset hJ ((isOrdinal_cardSuccIn hJ).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hJ ho))) (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
          hd hJ fun he ↦ hl ?_)
    have huu : S ∪ (D \ S) = D := by
      ext x
      rw [ZFSet.mem_union, ZFSet.mem_sdiff]
      exact ⟨fun h ↦ h.elim (fun h' ↦ hs h') And.left, fun h ↦
        (Classical.em (x ∈ S)).imp id (And.intro h)⟩
    rw [← huu]
    exact hasInjectionIn_union_of_infinite hJ (hasInjectionIn_of_subset omega_mem
      (hw.trans hk)) hS hd (hasInjectionIn_trans hS hκ hJ hi (hasInjectionIn_of_subset hκ hk)) he
  obtain ⟨f, hf, hf'⟩ := hi
  obtain ⟨u, hu, hu'⟩ := hI
  let R (a d : Z) := ZFSet.pair d a ∈ f ∨ a ∉ ran f ∧ ZFSet.pair a d ∈ u
  have hR : Definable2 M R := by
    have hr := ran_mem hf
    unfold R
    zfdef
  have hex : ∀ a ∈ J, ∃ d ∈ D, R a d := by
    intro a ha
    by_cases h : a ∈ ran f
    · obtain ⟨d, h⟩ := mem_ran.mp h
      exact ⟨d, hs (ZFSet.pair_mem_prod.mp (hf'.1.1 h)).1, .inl h⟩
    obtain ⟨d, hd', _⟩ := hu'.1.2 _ ha
    exact ⟨d, (ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hu'.1.1 hd')).2).1, .inr ⟨h, hd'⟩⟩
  obtain ⟨e, he, hef, hes⟩ := exists_selector_of_definable hJ hD hR hex
  refine ⟨e, he, ⟨hef, ?_⟩, ?_⟩
  · intro a ha b hb d hd₁ ha' hb'
    have ha'' := hes a ha
    have hb'' := hes b hb
    rw [apply_eq_of_mem (isFunction_of_isFunc hef) ha'] at ha''
    rw [apply_eq_of_mem (isFunction_of_isFunc hef) hb'] at hb''
    rcases ha'' with ha'' | ⟨_, ha''⟩ <;> rcases hb'' with hb'' | ⟨_, hb''⟩
    · exact (isFunction_of_isFunc hf'.1).2 _ _ _ ha'' hb''
    · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hu'.1.1 hb'')).2).2
        (ZFSet.pair_mem_prod.mp (hf'.1.1 ha'')).1).elim
    · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (hu'.1.1 ha'')).2).2
        (ZFSet.pair_mem_prod.mp (hf'.1.1 hb'')).1).elim
    exact hu'.2 _ ha _ hb _ (ZFSet.pair_mem_prod.mp (hu'.1.1 hb'')).2 ha'' hb''
  intro d hd'
  obtain ⟨a, ha, _⟩ := hf'.1.2 _ hd'
  have hk' := (ZFSet.pair_mem_prod.mp (hf'.1.1 ha)).2
  have hh := (hes a (hk hk')).resolve_right fun h ↦ h.1 (mem_ran.mpr ⟨_, ha⟩)
  exact ⟨a, hk', hf'.2 _ (ZFSet.pair_mem_prod.mp (hf'.1.1 hh)).1 _ hd' _ hk' hh ha⟩

private theorem support {F : Z} (hκ : κ ∈ M) (hc : IsCardinalIn M κ)
    (h₁ : aleph1In M ⊆ κ) (hD : D ∈ M) (hcc : HasAleph2CC M (bits hD))
    (hF : F ∈ funsIn M (ZFSet.prod κ κ) (antichainsIn M (bits hD))) :
    ∃ S ∈ M, S ⊆ D ∧ HasInjectionIn M S κ ∧
      ∀ z ∈ ZFSet.prod κ κ, ∀ p ∈ apply F z, dom p ⊆ S := by
  have hw := omega_subset_aleph1In.trans h₁
  have hk := prod_mem hκ hκ
  obtain ⟨hFM, hf⟩ := (mem_funsIn hk (antichainsIn_mem _)).mp hF
  let L := ZFSet.sUnion (ran F)
  have hl : L ∈ M := sUnion_mem (ran_mem hFM)
  have hL : HasInjectionIn M L κ := by
    refine hasInjectionIn_sUnion_of_indexed_card hκ hc hw hk
      (hasInjectionIn_card_prod_self hκ hc hw) hFM (isFunction_of_isFunc hf)
      (dom_eq_of_isFunc hf) fun z hz ↦ ?_
    obtain ⟨ha, ha'⟩ := (mem_antichainsIn _).mp (apply_mem_codomain hf hz)
    exact hasInjectionIn_trans ha aleph1In_mem hκ (hcc _ ha ha')
      (hasInjectionIn_of_subset aleph1In_mem h₁)
  have hs : L ⊆ (bits hD).P := by
    intro p hp
    obtain ⟨a, ha, hp⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨z, hz⟩ := mem_ran.mp ha
    exact ((mem_antichainsIn _).mp (ZFSet.pair_mem_prod.mp (hf.1 hz)).2).2.1 hp
  have hU := sUnion_mem hl
  have hbd : HasInjectionIn M (ZFSet.sUnion L) κ := by
    refine hasInjectionIn_sUnion_of_card hl hκ hc hw hL fun p hp ↦ ?_
    obtain ⟨hpM, hsub, _, hcnt⟩ := (bit hD).mp (hs hp)
    refine hasInjectionIn_trans hpM (prod_mem (dom_mem hpM) (zfNat_mem 2)) hκ
      (hasInjectionIn_of_subset hpM ?_) (hasInjectionIn_prod_of_bounds hκ hc hw
        (dom_mem hpM) (zfNat_mem 2) (hasInjectionIn_trans (dom_mem hpM) omega_mem hκ hcnt
          (hasInjectionIn_of_subset omega_mem hw)) (hasInjectionIn_of_subset (zfNat_mem 2)
          ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans hw)))
    intro z hz
    obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hz⟩, hb⟩
  refine ⟨_, dom_mem hU, ?_, hasInjectionIn_trans (dom_mem hU) hU hκ
    (hasInjectionIn_domain hU) hbd, ?_⟩
  · intro a ha
    obtain ⟨b, hb⟩ := mem_dom.mp ha
    obtain ⟨p, hp, hab⟩ := ZFSet.mem_sUnion.mp hb
    exact (ZFSet.pair_mem_prod.mp (((bit hD).mp (hs hp)).2.1 hab)).1
  intro z hz p hp a ha
  obtain ⟨b, hb⟩ := mem_dom.mp ha
  have hm := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hz)
  exact mem_dom.mpr ⟨_, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
    ⟨_, mem_ran.mpr ⟨_, hm⟩, hp⟩, hb⟩⟩

end

private def Hit (F x i q : Z) : Prop :=
  ∃ u ∈ F, ∃ t ∈ u, ∃ r ∈ t, u = ZFSet.pair (ZFSet.pair x i) r ∧ r ⊆ q

private theorem hit_iff {F x i q : Z} :
    Hit F x i q ↔ ∃ r, ZFSet.pair (ZFSet.pair x i) r ∈ F ∧ r ⊆ q := by
  constructor
  · rintro ⟨_, hu, t, _, r, _, rfl, h⟩
    exact ⟨r, hu, h⟩
  rintro ⟨r, hr, h⟩
  exact ⟨_, hr, _, ZFSet.mem_pair.mpr (.inr rfl), r, ZFSet.mem_pair.mpr (.inr rfl), rfl, h⟩

private theorem hit_mono {F x i q r : Z} (h : q ⊆ r) (hh : Hit F x i q) :
    Hit F x i r := by
  obtain ⟨p, hp, hs⟩ := hit_iff.mp hh
  exact hit_iff.mpr ⟨p, hp, hs.trans h⟩

section
variable {M : Set Z} [TransitiveModel M] {κ J D S F e : Z}

private theorem restrict_inj (h : κ ⊆ J) (hi : IsInjection J D e) :
    IsInjection κ D (restrict e κ) := by
  refine ⟨⟨?_, ?_⟩, fun _ ha _ hb _ hd hx hy ↦ hi.2 _ (h ha) _ (h hb) _ hd
    (pair_mem_restrict.mp hx).1 (pair_mem_restrict.mp hy).1⟩
  · intro z hz
    obtain ⟨hab, a, ha, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hi.1.1 hab)).2⟩
  intro a ha
  obtain ⟨b, hb, hu⟩ := hi.1.2 _ (h ha)
  exact ⟨b, pair_mem_restrict.mpr ⟨hb, ha⟩, fun c hc ↦ hu _ (pair_mem_restrict.mp hc).1⟩

private theorem compress (hD : D ∈ M) (hκ : κ ∈ M) (he : e ∈ M) (hi : IsInjection κ D e)
    (hF : F ∈ funsIn M (ZFSet.prod κ κ) (antichainsIn M (bits hD)))
    (hs : ∀ z ∈ ZFSet.prod κ κ, ∀ p ∈ apply F z, ∀ d ∈ dom p, ∃ a ∈ κ, apply e a = d)
    {G : Set Z} (hG : IsGeneric (bits hD) G) :
    ∃ B ∈ M, ∀ x ∈ κ, ∀ i ∈ κ, (∃ p ∈ apply F (ZFSet.pair x i), p ∈ G) ↔
      ∃ q ∈ proj hκ e G, Hit B x i q := by
  have hk := prod_mem hκ hκ
  obtain ⟨hf, hf'⟩ := (mem_funsIn hk (antichainsIn_mem _)).mp hF
  let R (z q : Z) := ∃ p ∈ apply F z, ∀ a ∈ κ, ∀ b ∈ two,
    ZFSet.pair (apply e a) b ∈ p → ZFSet.pair a b ∈ q
  have h2 : two ∈ M := zfNat_mem _
  have hd : Definable2 M R := by unfold R; zfdef
  let B := ZFSet.pairSep R (ZFSet.prod κ κ) (bits hκ).P
  refine ⟨B, pairSep_mem hd hk (bits hκ).P_mem, fun x hx i hi' ↦ ?_⟩
  have hz := ZFSet.pair_mem_prod.mpr ⟨hx, hi'⟩
  constructor
  · rintro ⟨p, hp, hpg⟩
    obtain ⟨q, hq, hq', hqa⟩ := pull_exact hκ hD he hi (hG.subset hpg)
    exact ⟨q, ⟨hq, p, hpg, hq'⟩, hit_iff.mpr ⟨q, pair_mem_pairSep.mpr
      ⟨hz, hq, p, hp, fun _ ha _ _ h ↦ hqa _ ha _ h⟩, subset_rfl⟩⟩
  rintro ⟨q, ⟨_, u, hu, hqu⟩, hq⟩
  obtain ⟨r, hr, hrq⟩ := hit_iff.mp hq
  obtain ⟨_, _, p, hp, hp'⟩ := pair_mem_pairSep.mp hr
  have hpD := ((mem_antichainsIn _).mp (apply_mem_codomain hf' hz)).2.1 hp
  refine ⟨p, hp, hG.upward hu hpD ((ble hD).mpr ⟨hG.subset hu, hpD, ?_⟩)⟩
  intro z h
  obtain ⟨d, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (((bit hD).mp hpD).2.1 h)
  obtain ⟨a, ha, rfl⟩ := hs _ hz p hp d (mem_dom.mpr ⟨b, h⟩)
  exact hqu _ _ (hrq (hp' a ha b hb h))

end
section
open Forcing.PureDelta0

private theorem injection_formula (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

private theorem inj_formula (a b : ℕ) :
    PureFormula (fun T : Set Z ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (injection_formula (a + 1) (b + 1) 0).toPureFormula

private def IsPool (V : Set Z) (W T K Q : Z) : Prop :=
  ∀ q ∈ V, q ∈ Q ↔ ∃ d ∈ V, d ⊆ K ∧ HasInjectionIn V d W ∧ ZFSet.IsFunc d T q

private theorem pool_formula :
    PureFormula (fun T : Set Z ↦ fun ρ ↦ IsPool T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  PureFormula.all ((mem 0 4).toPureFormula.iff (PureFormula.ex ((subset 0 4).toPureFormula.and
    ((inj_formula 0 2).and (isFunc 0 3 1).toPureFormula))))

private theorem pool {V : Set Z} [TransitiveModel V] {K : Z} (hK : K ∈ V) :
    IsPool V ZFSet.omega two K (bits hK).P := by
  intro q hq
  rw [bit]
  constructor
  · rintro ⟨_, hs, hf, hc⟩
    refine ⟨dom q, dom_mem hq, fun a ha ↦ ?_, hc, ?_, hf.isFunc_dom_ran.2⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp ha
      exact (ZFSet.pair_mem_prod.mp (hs hb)).1
    intro z hz
    obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hz⟩, hb⟩
  rintro ⟨d, _, hd, hi, hf⟩
  refine ⟨hq, ?_, isFunction_of_isFunc hf, (dom_eq_of_isFunc hf).symm ▸ hi⟩
  intro z hz
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hd ha, hb⟩

private theorem hit_formula (F x i q : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ Hit (ρ F) (ρ x) (ρ i) (ρ q)) := by
  have h : PureDelta0 (fun ρ : ℕ → Z ↦ ∃ u ∈ ρ F, ∃ t ∈ u, ∃ r ∈ t, ∃ s ∈ u, ∃ a ∈ s,
      u = ZFSet.pair a r ∧ a = ZFSet.pair (ρ x) (ρ i) ∧ r ⊆ ρ q) :=
    bex F (bex 0 (bex 0 (bex 2 (bex 0 ((isPair 0 2 4).and
      ((isPair (x+5) (i+5) 0).and (subset 2 (q+5))))))))
  refine h.of_iff fun ρ ↦ ⟨?_, ?_⟩
  · rintro ⟨u, hu, t, ht, r, hr, _, _, _, _, he, rfl, h⟩
    exact ⟨u, hu, t, ht, r, hr, he, h⟩
  rintro ⟨_, hu, t, ht, r, hr, rfl, h⟩
  exact ⟨_, hu, t, ht, r, hr, _, ZFSet.mem_pair.mpr (.inr rfl), _,
    ZFSet.mem_pair.mpr (.inl rfl), rfl, rfl, h⟩

private def Fits (Q F E B x q : Z) : Prop :=
  ∀ i ∈ E, (i ∈ B → Hit F x i q) ∧ (i ∉ B → ∀ r ∈ Q, q ⊆ r → ¬ Hit F x i r)

private def Possible (Q K F E B T p : Z) : Prop :=
  ∃ q ∈ Q, p ⊆ q ∧ ∃ x ∈ K, x ∉ T ∧ Fits Q F E B x q

private theorem fits_formula (Q F E B x q : ℕ) :
    PureDelta0 (fun ρ : ℕ → Z ↦ Fits (ρ Q) (ρ F) (ρ E) (ρ B) (ρ x) (ρ q)) :=
  ball E (((mem 0 (B+1)).imp (hit_formula (F+1) (x+1) 0 (q+1))).and
    ((mem 0 (B+1)).not.imp (ball (Q+1) ((subset (q+2) 0).imp
      (hit_formula (F+2) (x+2) 1 0).not))))

private theorem possible_formula : PureDelta0 (fun ρ : ℕ → Z ↦
    Possible (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6)) :=
  bex 0 ((subset 7 0).and (bex 2 ((mem 0 7).not.and (fits_formula 2 4 5 6 0 1))))

end

section
variable {M : CTM.{0}} {κ U : Z}

private theorem old_small {P : ForcingPoset M.carrier} (hP : IsSigmaClosed M.carrier P)
    {G : Set Z} (hG : IsGeneric P G) {a E : Z} (ha : a ∈ M.carrier)
    (hE : E ∈ (M.extend P hG).carrier) (hs : E ⊆ a)
    (hc : IsCountableIn (M.extend P hG).carrier E) : E ∈ M.carrier ∧ IsCountableIn M.carrier E := by
  rcases (isCountableIn_iff_empty_or_surj hE).mp hc with rfl | ⟨f, hf, hfn, hfs⟩
  · exact ⟨empty_mem _, isCountableIn_empty⟩
  have hh : ZFSet.IsFunc ZFSet.omega a f := by
    refine ⟨fun z hz ↦ ?_, hfn.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hs hy⟩
  have hm := countablyClosed_no_new_funs_omega M P
    ((isCountablyClosedIn_iff_isSigmaClosed _).mpr hP) hG ha f
    ((mem_funsIn (M := (M.extend P hG).carrier) omega_mem
      (subset_genericExtension P hG.one_mem ha)).mpr ⟨hf, hh⟩)
  have he : ran f = E := by
    ext y
    rw [mem_ran]
    exact ⟨fun ⟨x, hx⟩ ↦ (ZFSet.pair_mem_prod.mp (hfn.1 hx)).2, fun hy ↦
      let ⟨x, _, hx⟩ := hfs y hy
      ⟨x, hx⟩⟩
  have hEm : E ∈ M.carrier := he ▸ ran_mem hm
  exact ⟨hEm, (isCountableIn_iff_empty_or_surj hEm).mpr (.inr ⟨f, hm, hfn, hfs⟩)⟩

private theorem small_stage (h : IsSupercompactIn M.carrier κ) {a : Z}
    (ha : a ∈ M.carrier) (hs : a ⊆ κ) (hc : IsCountableIn M.carrier a) :
    a ∈ vStageIn M.carrier κ := by
  obtain ⟨β, hb, hβ⟩ := exists_bound_lt_of_regular h.1 h.2.2.1 h.2.1 ha hs ⟨_, h.2.1, hc⟩
  exact subset_mem_vStageIn h.1 h.2.2.1.1 ha (fun _ hx ↦ hβ _ hx) (mem_vStageIn_of_mem h hb)

private theorem bit_stage (h : IsSupercompactIn M.carrier κ) {p : Z}
    (hp : p ∈ (bits h.1).P) : p ∈ vStageIn M.carrier κ := by
  obtain ⟨hm, hs, _, hc⟩ := (bit h.1).mp hp
  have hds : dom p ⊆ κ := by
    intro a ha
    obtain ⟨b, hb⟩ := mem_dom.mp ha
    exact (ZFSet.pair_mem_prod.mp (hs hb)).1
  have ht : two ∈ κ := h.2.2.1.1.1.isTransitive.mem_trans (zfNat_mem_omega 2) h.2.1
  refine subset_mem_vStageIn h.1 h.2.2.1.1 hm ?_ (prod_mem_vStageIn h.1 h.2.1 h.2.2.1.1
    (small_stage h (dom_mem hm) hds hc) (mem_vStageIn_of_mem h ht))
  intro z hz
  obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hz⟩, hb⟩

private def emb (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U) :=
  ultrapowerEmb M.carrier h.1 h.2.1 h.1 u

private theorem emb_mem (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U)
    {x : Z} (hx : x ∈ M.carrier) : emb h u x ∈ M.carrier :=
  ultrapowerCarrier_subset h.1 h.2.1 h.1 u (ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u hx)

private theorem emb_pool (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U) :
    emb h u (bits h.1).P = (bits (emb_mem h u h.1)).P := by
  let N := ultrapowerCTM M h.1 h.2.1 h.1 u
  let j := emb h u
  have hsub : N.carrier ⊆ M.carrier := ultrapowerCarrier_subset h.1 h.2.1 h.1 u
  have hm {x : Z} (hx : x ∈ M.carrier) : j x ∈ N.carrier :=
    ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u hx
  have hK := hm h.1
  have hQ := (bits h.1).P_mem
  have hpool : IsPool N.carrier ZFSet.omega two (j κ) (j (bits h.1).P) := by
    obtain ⟨φ, hφ⟩ := pool_formula.exists_formula
    let ρ : ℕ → Z := envCons ZFSet.omega (envCons two (envCons κ (fun _ ↦ (bits h.1).P)))
    have hr (n : ℕ) : ρ n ∈ M.carrier := by
      rcases n with _ | _ | _ | n
      exacts [omega_mem, zfNat_mem 2, h.1, hQ]
    have hh : IsPool N.carrier (j ZFSet.omega) (j two) (j κ) (j (bits h.1).P) :=
      (hφ N.carrier trans (j ∘ ρ) (fun n ↦ hm (hr n))).mp
        ((ultrapowerEmb_elementary h.1 h.2.1 h.1 u φ ρ hr).mp
          ((hφ M.carrier trans ρ hr).mpr (pool h.1)))
    have fixed {x : Z} (hx : x ∈ κ) : j x = x :=
      ultrapowerEmb_eq_self h h.1 u (mem_vStageIn_of_mem h hx)
    rwa [fixed h.2.1, fixed (h.2.2.1.1.1.isTransitive.mem_trans
      (zfNat_mem_omega 2) h.2.1)] at hh
  have he : j (bits h.1).P = (bits hK).P := by
    ext p
    exact ⟨fun hp ↦ (pool hK p (trans (hm hQ) hp)).mpr
      ((hpool p (trans (hm hQ) hp)).mp hp), fun hp ↦
      (hpool p (trans (bits hK).P_mem hp)).mpr ((pool hK p (trans (bits hK).P_mem hp)).mp hp)⟩
  refine he.trans ?_
  ext p
  rw [bit, bit]
  constructor
  · rintro ⟨hp, hs, hf, hc⟩
    exact ⟨hsub hp, hs, hf, HasInjectionIn.in_larger_model hc hsub⟩
  rintro ⟨hp, hs, hf, hc⟩
  have hω := h.2.2.1.2.1
  have hd := dom_mem hp
  have hi := hasInjectionIn_trans hd omega_mem h.1 hc (hasInjectionIn_of_subset omega_mem hω)
  have hk := h.2.2.1.1
  have hpn : p ∈ N.carrier := by
    refine subset_mem_ultrapower_of_hasInjectionIn h.1 h.2.1 hk h.1 hk.1 u hp
      (fun _ hz ↦ trans (M := N.carrier) (prod_mem (M := N.carrier) hK (zfNat_mem 2)) (hs hz)) ?_
    refine hasInjectionIn_trans hp (prod_mem hd (zfNat_mem 2)) h.1
      (hasInjectionIn_of_subset hp ?_) (hasInjectionIn_prod_of_bounds h.1 hk hω hd (zfNat_mem 2)
        hi (hasInjectionIn_of_subset (zfNat_mem 2)
          ((isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)).trans hω)))
    intro z hz
    obtain ⟨a, _, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
    exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hz⟩, hb⟩
  exact ⟨hpn, hs, hf, (hasInjectionIn_ultrapower_iff h.1 h.2.1 hk h.1 hk.1 u
    (dom_mem (M := N.carrier) hpn) (omega_mem (M := N.carrier)) hi).mpr hc⟩

end

section
variable {M : CTM.{0}} {κ U K E T B p F x : Z}

private theorem reflect_possible (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U)
    (hF : F ∈ M.carrier)
    (hE : E ∈ vStageIn M.carrier κ) (hB : B ∈ vStageIn M.carrier κ)
    (hT : T ∈ vStageIn M.carrier κ) (hp : p ∈ (bits h.1).P) :
    Possible (bits (emb_mem h u h.1)).P (emb h u κ) (emb h u F) E B T p →
      Possible (bits h.1).P κ F E B T p := by
  let j := emb h u
  let N := ultrapowerCTM M h.1 h.2.1 h.1 u
  let ρ : ℕ → Z := envCons (bits h.1).P
    (envCons κ (envCons F (envCons E (envCons B (envCons T (fun _ ↦ p))))))
  have hm {a : Z} (ha : a ∈ vStageIn M.carrier κ) := trans (vStageIn_mem h.1) ha
  have hr (n : ℕ) : ρ n ∈ M.carrier := by
    rcases n with _ | _ | _ | _ | _ | _ | n
    exacts [(bits h.1).P_mem, h.1, hF, hm hE, hm hB, hm hT, trans (bits h.1).P_mem hp]
  obtain ⟨φ, _, hφ⟩ := possible_formula.exists_formula
  intro hpos
  have hh : Possible (j (bits h.1).P) (j κ) (j F) (j E) (j B) (j T) (j p) := by
    have fix {a : Z} (ha : a ∈ vStageIn M.carrier κ) : j a = a := ultrapowerEmb_eq_self h h.1 u ha
    have hQ : j (bits h.1).P = (bits (emb_mem h u h.1)).P := emb_pool h u
    rwa [fix hE, fix hB, fix hT, fix (bit_stage h hp), hQ]
  exact (hφ M.carrier trans ρ hr).mp ((ultrapowerEmb_elementary h.1 h.2.1 h.1 u φ ρ hr).mpr
    ((hφ N.carrier trans (j ∘ ρ) (fun n ↦
      ultrapowerEmb_mem_carrier h.1 h.2.1 h.1 u (hr n))).mpr hh))

private theorem settles (hK : K ∈ M.carrier) {G : Set Z} (hG : IsGeneric (bits hK) G)
    (hF : F ∈ M.carrier) (hx : x ∈ M.carrier) (hE : E ∈ M.carrier)
    (hc : IsCountableIn M.carrier E)
    (h : ∀ i ∈ E, i ∈ B ↔ ∃ q ∈ G, Hit F x i q) :
    ∃ q ∈ G, Fits (bits hK).P F E B x q := by
  rcases (isCountableIn_iff_empty_or_surj hE).mp hc with rfl | ⟨f, hf, hfn, hfs⟩
  · exact ⟨_, hG.one_mem, fun i hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
  let R (n q : Z) := Hit F x (apply f n) q
  have hd : Definable2 M.carrier (Hit F x) :=
    ((hit_formula 2 3 0 1).toDefinable2 [F, x] (by simp [hF, hx])).of_iff fun _ _ ↦ Iff.rfl
  have hr : Definable2 M.carrier R := by unfold R; zfdef [hd]
  have hq := (bits hK).definable_decidesAt hr
  have hd' : Definable1 M.carrier (fun q ↦ ∀ n ∈ ZFSet.omega, (bits hK).DecidesAt R n q) :=
    DefinablePred.ball_const trans omega_mem hq
  have hw := (bclosed hK).closedBelow.distributive aleph1In_mem isOrdinal_aleph1In
    omega_mem_aleph1In
  obtain ⟨q, hqg, hdec, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd' (by
    intro p hp _
    exact hw R hr (fun _ _ _ _ _ _ hl ↦ hit_mono ((ble hK).mp hl).2.2) p hp)
  refine ⟨q, hqg, fun i hi ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hfs i hi
  have he' : Hit F x i q ∨ ∀ r ∈ (bits hK).P, (bits hK).Le r q → ¬ Hit F x i r := by
    rw [← apply_eq_of_mem (isFunction_of_isFunc hfn) he]
    exact hdec n hn
  constructor
  · intro hi'
    obtain ⟨r, hr, hh⟩ := (h i hi).mp hi'
    obtain ⟨s, hs, hsq, hsr⟩ := hG.directed hqg hr
    exact he'.resolve_right fun ha ↦ ha s (hG.subset hs) hsq (hit_mono ((ble hK).mp hsr).2.2 hh)
  exact fun hi' r hr hqr ↦ (he'.resolve_left fun hh ↦ hi' ((h i hi).mpr ⟨_, hqg, hh⟩))
    r hr ((ble hK).mpr ⟨hr, hG.subset hqg, hqr⟩)

private theorem realize_pattern (hK : K ∈ M.carrier) {G : Set Z} (hG : IsGeneric (bits hK) G)
    (hF : F ∈ M.carrier) (hE : E ∈ M.carrier) (hB : B ∈ M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ p ∈ G, Possible (bits hK).P K F E B T p) :
    ∃ x ∈ K, x ∉ T ∧ ∀ i ∈ E, i ∈ B ↔ ∃ q ∈ G, Hit F x i q := by
  have hP := (bits hK).P_mem
  let Good (q : Z) := ∃ x ∈ K, x ∉ T ∧ Fits (bits hK).P F E B x q
  have hd : Definable2 M.carrier (Fits (bits hK).P F E B) :=
    ((fits_formula 2 3 4 5 0 1).toDefinable2 [(bits hK).P, F, E, B]
      (by simp [hP, hF, hE, hB])).of_iff fun _ _ ↦ Iff.rfl
  have hg : Definable1 M.carrier Good := by unfold Good; zfdef [hd]
  have ha : Definable1 M.carrier (fun p ↦ Good p ∨ ∀ q ∈ (bits hK).P, p ⊆ q → ¬ Good q) :=
    by zfdef [hg]
  obtain ⟨p, hp, hh, _⟩ := hG.meets_definable_denseBelow hG.one_mem ha (by
    intro p hp _
    by_cases he : ∃ q ∈ (bits hK).P, p ⊆ q ∧ Good q
    · obtain ⟨q, hq, hq', hh⟩ := he
      exact ⟨_, hq, (ble hK).mpr ⟨hq, hp, hq'⟩, .inl hh⟩
    exact ⟨_, hp, (bits hK).le_refl _ hp, .inr fun q hq hs hg ↦ he ⟨_, hq, hs, hg⟩⟩)
  obtain ⟨q, hq, hs, hg⟩ := h p hp
  obtain ⟨x, hx, hxt, hf⟩ := hh.resolve_right fun he ↦ he _ hq hs hg
  refine ⟨x, hx, hxt, fun i hi ↦ ⟨fun h ↦ ⟨_, hp, (hf i hi).1 h⟩, ?_⟩⟩
  rintro ⟨r, hr, h⟩
  obtain ⟨s, hs, hsp, hsr⟩ := hG.directed hp hr
  exact Classical.byContradiction fun hn ↦ (hf i hi).2 hn s (hG.subset hs)
    ((ble hK).mp hsp).2.2 (hit_mono ((ble hK).mp hsr).2.2 h)

end

private def TraceIn (V : Set Z) (W K : Z) : Prop :=
  ∀ R ∈ V, ∃ L ∈ V, ∀ E ∈ V, E ⊆ K → HasInjectionIn V E W →
    ∀ T ∈ V, T ⊆ K → HasInjectionIn V T W →
      ∃ x ∈ K, x ∉ T ∧ ∀ i ∈ E, i ∈ L ↔ ZFSet.pair x i ∈ R

section
variable {M : CTM.{0}} {κ U D : Z}

private theorem trace_in (h : IsSupercompactIn M.carrier κ)
    (u : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ κ U)
    (hD : D ∈ M.carrier) (hl : ¬ HasInjectionIn M.carrier D (emb h u κ))
    (hcc : HasAleph2CC M.carrier (bits hD)) {G : Set Z} (hG : IsGeneric (bits hD) G) :
    TraceIn (M.extend (bits hD) hG).carrier ZFSet.omega κ := by
  let V := (M.extend (bits hD) hG).carrier
  have hMV : M.carrier ⊆ V := subset_genericExtension _ hG.one_mem
  let j := emb h u
  let J := j κ
  have hk := h.1
  have hJ : J ∈ M.carrier := emb_mem h u hk
  have ho : J.IsOrdinal := ultrapowerEmb_isOrdinal hk h.2.1 hk u hk h.2.2.1.1.1
  have hkj : κ ∈ J := j_U_kappa_gt_lambda hk h.2.1 h.2.2.1.1 hk h.2.2.1.1.1 u
  have hsub : κ ⊆ J := ho.isTransitive _ hkj
  intro R hR
  obtain ⟨τ, hτ, ht, rfl⟩ := hR
  obtain ⟨F, hF, _, hread⟩ := ccc_nice_antichain_map M (bits hD) (prod_mem hk hk) hτ ht
  have h₁ := h.2.2.1.1.1.isTransitive _ (aleph1In_mem_of_isSupercompactIn h)
  obtain ⟨S, hS, hs, hi, hsupport⟩ := support hk h.2.2.1.1 h₁ hD hcc hF
  obtain ⟨e, he, hei, hes⟩ := extend_slots hk hJ hD ho hsub h.2.2.1.2.1 hl hS hs hi
  let e₀ := restrict e κ
  have he₀ : e₀ ∈ M.carrier := restrict_mem he hk
  have hi₀ := restrict_inj hsub hei
  have hem {a : Z} (ha : a ∈ κ) : apply e₀ a = apply e a :=
    apply_restrict (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ hsub ha) ha
  let g := proj hk e₀ G
  let H := proj hJ e G
  have hg : IsGeneric (bits hk) g := generic_proj hk hD he₀ hi₀ hG
  have hH : IsGeneric (bits hJ) H := generic_proj hJ hD he hei hG
  have hgh : g ⊆ H := by
    rintro q ⟨hq, p, hp, hpq⟩
    obtain ⟨hqM, hs', hf, hc⟩ := (bit hk).mp hq
    refine ⟨(bit hJ).mpr ⟨hqM, ?_, hf, hc⟩, p, hp, fun a b hab ↦ ?_⟩
    · intro z hz
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hs' hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hsub ha, hb⟩
    rw [← hem (ZFSet.pair_mem_prod.mp (hs' hab)).1]
    exact hpq _ _ hab
  obtain ⟨A, hA, hcomp⟩ := compress hD hk he₀ hi₀ hF (by
    intro z hz p hp d hd
    obtain ⟨a, ha, hd'⟩ := hes d (hsupport z hz p hp hd)
    exact ⟨a, ha, (hem ha).trans hd'⟩) hG
  let W := genericSet (bits hD) G
  let L := ZFSet.sep (fun i ↦ ∃ q ∈ (bits hJ).P, (∃ p ∈ W, Pull e p q) ∧ Hit (j A) κ i q) κ
  have hL : L ∈ V := by
    have hw : W ∈ V := genericSet_mem_genericExtension _ hG.toIsFilter
    have hp := hMV (bits hJ).P_mem
    have hd := pull_def (hMV he)
    have hj : j A ∈ V := hMV (emb_mem h u hA)
    have hhit : Definable2 V (Hit (j A) κ) :=
      ((hit_formula 2 3 0 1).toDefinable2 [j A, κ]
        (by simp [hj, hMV hk])).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (by zfdef [hd, hhit]) (hMV hk)
  refine ⟨L, hL, fun E hE he' hc T hT ht' hct ↦ ?_⟩
  obtain ⟨heM, hec⟩ := old_small (bclosed hD) hG hk hE he' hc
  obtain ⟨htM, htc⟩ := old_small (bclosed hD) hG hk hT ht' hct
  let B := E ∩ L
  have hB : B ∈ V := inter_mem (hMV heM) hL
  have hb : B ⊆ E := fun _ h ↦ (ZFSet.mem_inter.mp h).1
  obtain ⟨hbM, hbc⟩ := old_small (bclosed hD) hG heM hB hb
    (isCountableIn_of_subset hB (hMV heM) hb hc)
  have hs' : ∀ i ∈ E, i ∈ B ↔ ∃ q ∈ H, Hit (j A) κ i q := by
    intro i hi'
    rw [show B = E ∩ L from rfl, ZFSet.mem_inter, and_iff_right hi']
    unfold L
    rw [ZFSet.mem_sep, and_iff_right (he' hi')]
    constructor
    · rintro ⟨q, hq, ⟨p, hp, hpq⟩, ha⟩
      exact ⟨q, ⟨hq, p, (mem_genericSet hG.subset).mp hp, hpq⟩, ha⟩
    rintro ⟨q, ⟨hq, p, hp, hpq⟩, ha⟩
    exact ⟨_, hq, ⟨_, (mem_genericSet hG.subset).mpr hp, hpq⟩, ha⟩
  obtain ⟨q, hq, hfit⟩ := settles hJ hH (emb_mem h u hA) hk heM hec hs'
  have hpos (p : Z) (hp : p ∈ g) : Possible (bits hk).P κ A E B T p := by
    apply reflect_possible h u hA (small_stage h heM he' hec)
      (small_stage h hbM (hb.trans he') hbc) (small_stage h htM ht' htc) (hg.subset hp)
    obtain ⟨r, hr, hrp, hrq⟩ := hH.directed (hgh hp) hq
    have hqr := ((ble hJ).mp hrq).2.2
    refine ⟨r, hH.subset hr, ((ble hJ).mp hrp).2.2, κ, hkj,
      fun hn ↦ ZFSet.mem_irrefl _ (ht' hn), fun i hi' ↦ ?_⟩
    exact ⟨fun hi ↦ hit_mono hqr ((hfit i hi').1 hi),
      fun hi s hs h ↦ (hfit i hi').2 hi s hs (hqr.trans h)⟩
  obtain ⟨x, hx, hxT, hspec⟩ := realize_pattern hk hg hA heM hbM htM hpos
  refine ⟨x, hx, hxT, fun i hi' ↦ ?_⟩
  rw [hread _ (ZFSet.pair_mem_prod.mpr ⟨hx, he' hi'⟩) G hG, hcomp x hx i (he' hi')]
  exact (show i ∈ L ↔ i ∈ B by simp [B, hi']).trans (hspec i hi')

end

private def ModelClaim (V : Set Z) [TransitiveModel V] : Prop :=
  ∃ K ∈ V, ¬ HasInjectionIn V (powersetIn V (powersetIn V ZFSet.omega)) K ∧
    TraceIn V ZFSet.omega K

private theorem model_ch {M : CTM.{0}} {κ : Z} (h : IsSupercompactIn M.carrier κ)
    (hc : CHIn M.carrier) : ∃ N : CTM.{0}, ModelClaim N.carrier := by
  have hk := h.1
  have hko := h.2.2.1.1.1
  obtain ⟨U, _, u⟩ := h.2.2.2 κ hk hko subset_rfl
  let J := emb h u κ
  have hJ : J ∈ M.carrier := emb_mem h u hk
  have ho : J.IsOrdinal := ultrapowerEmb_isOrdinal hk h.2.1 hk u hk hko
  have hkj : κ ∈ J := j_U_kappa_gt_lambda hk h.2.1 h.2.2.1.1 hk hko u
  let L := cardSuccIn M.carrier J
  have hl : L ∈ M.carrier := cardSuccIn_mem hJ
  let D := ZFSet.prod L (aleph1In M.carrier)
  have hd : D ∈ M.carrier := prod_mem hl aleph1In_mem
  have hsize : ¬ HasInjectionIn M.carrier D J := by
    intro hi
    have hy : zfNat 0 ∈ aleph1In M.carrier := omega_subset_aleph1In (zfNat_mem_omega 0)
    have hm := trans (M := M.carrier) aleph1In_mem hy
    apply not_hasInjectionIn_cardSuccIn hJ
    refine hasInjectionIn_trans hl hd hJ (hasInjectionIn_of_selector hl hd
      (P := fun a b ↦ b = ZFSet.pair a (zfNat 0)) (by zfdef)
      (fun a ha ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha, hy⟩, rfl⟩) ?_) hi
    exact fun _ _ _ _ _ _ he he' ↦ (ZFSet.pair_inj.mp (he.symm.trans he')).1
  let P := addOmega1Poset M.carrier L hl
  have hcc := addOmega1Poset_aleph2_cc_of_ch hc hl
  obtain ⟨G, hg, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hg
  have hmn : M.carrier ⊆ N.carrier := subset_genericExtension P hg.one_mem
  refine ⟨N, κ, hmn hk, ?_, trace_in h u hd hsize hcc hg⟩
  intro hi
  have h1 := hko.isTransitive _ (aleph1In_mem_of_isSupercompactIn h)
  have he : cardSuccIn N.carrier κ = cardSuccIn M.carrier κ :=
    aleph2CC_preserves_cardSuccIn_ge_aleph1 M P hcc hg hk h.2.2.1.1 h1
  have hL : cardSuccIn N.carrier κ ⊆ L := by
    rw [he]
    intro α hα
    have ha := trans (cardSuccIn_mem hk) hα
    exact (mem_cardSuccIn_iff hJ ha ((isOrdinal_cardSuccIn hk).mem hα)).mpr
      (hasInjectionIn_trans ha hk hJ (hasInjectionIn_of_mem_cardSuccIn hk hα)
        (hasInjectionIn_of_subset hk (ho.isTransitive _ hkj)))
  have hw := powersetIn_mem (omega_mem (M := N.carrier))
  have h₁ := aleph1In_mem (M := N.carrier)
  have h₁' := hasInjectionIn_aleph1_of_not_isCountableIn hw not_isCountableIn_powersetIn_omega
  apply not_hasInjectionIn_cardSuccIn (hmn hk)
  exact hasInjectionIn_trans (cardSuccIn_mem (hmn hk)) (hmn hl) (hmn hk)
    (hasInjectionIn_of_subset (cardSuccIn_mem (hmn hk)) hL)
    (hasInjectionIn_trans (hmn hl) (powersetIn_mem h₁) (hmn hk)
      (addOmega1Poset_adds_kappa_subsets M hl hg)
      (hasInjectionIn_trans (powersetIn_mem h₁) (powersetIn_mem hw) (hmn hk)
        (hasInjectionIn_powersetIn_of_hasInjectionIn h₁ hw h₁') hi))

section
open Forcing.PureDelta0

private def IsPower (V : Set Z) (a p : Z) := ∀ x ∈ V, x ∈ p ↔ x ⊆ a

private theorem power_formula (a p : ℕ) : PureFormula
    (fun V : Set Z ↦ fun ρ ↦ IsPower V (ρ a) (ρ p)) :=
  PureFormula.all ((mem 0 (p+1)).iff (subset 0 (a+1))).toPureFormula

private theorem trace_formula (w k : ℕ) :
    PureFormula (fun V : Set Z ↦ fun ρ ↦ TraceIn V (ρ w) (ρ k)) :=
  PureFormula.all (PureFormula.ex (PureFormula.all ((subset 0 (k+3)).toPureFormula.imp
    ((inj_formula 0 (w+3)).imp (PureFormula.all ((subset 0 (k+4)).toPureFormula.imp
      ((inj_formula 0 (w+4)).imp (bex (k+4) ((mem 0 1).not.and
        (ball 2 ((mem 0 4).iff (pair_mem 1 0 5))))).toPureFormula)))))))

private def Expanded (V : Set Z) : Prop :=
  ∃ w ∈ V, w = ZFSet.omega ∧ ∃ a ∈ V, IsPower V w a ∧ ∃ b ∈ V, IsPower V a b ∧
    ∃ k ∈ V, ¬ HasInjectionIn V b k ∧ TraceIn V w k

private theorem sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ V : Set Z, ∀ [TransitiveModel V], Satisfies V φ ↔ ModelClaim V := by
  have hs : PureFormula (fun V : Set Z ↦ fun _ ↦ Expanded V) :=
    PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((power_formula 1 0).and
      (PureFormula.ex ((power_formula 1 0).and (PureFormula.ex ((inj_formula 1 0).not.and
        (trace_formula 3 0))))))))
  obtain ⟨φ, hφ⟩ := hs.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun V _ ↦ ?_⟩
  refine (realize_closeAll (nonempty (M := V)) φ.freeBound φ (Expanded V)
    (hφ V trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem V)).trans ?_
  have he {a b : Z} (ha : a ∈ V) (hb : b ∈ V) : IsPower V a b ↔ b = powersetIn V a := by
    constructor
    · intro h
      ext x
      rw [mem_powersetIn ha]
      exact ⟨fun hx ↦ ⟨trans hb hx, (h x (trans hb hx)).mp hx⟩, fun ⟨hx, hs⟩ ↦ (h x hx).mpr hs⟩
    rintro rfl x hx
    rw [mem_powersetIn ha, and_iff_right hx]
  have hw : ZFSet.omega.{0} ∈ V := omega_mem
  have hp := powersetIn_mem hw
  constructor
  · rintro ⟨_, _, rfl, a, ha, h₁, b, hb, h₂, h⟩
    rw [(he hw ha).mp h₁] at h₂
    rw [(he hp hb).mp h₂] at h
    exact h
  exact fun h ↦ ⟨_, hw, rfl, _, hp, (he hw hp).mpr rfl, _, powersetIn_mem hp,
    (he hp (powersetIn_mem hp)).mpr rfl, h⟩

end

open Set Cardinal CohenSymmetry

/-- Every square Boolean table has a row of truth values each countable part
of which occurs as often as desired outside any countable set of rows. -/
@[expose] public def Traces (X : Type) : Prop :=
  ∀ R : X → X → Prop, ∃ L : Set X, ∀ E : Set X, E.Countable →
    ∀ T : Set X, T.Countable → ∃ x ∉ T, ∀ i ∈ E, i ∈ L ↔ R x i

/-- A table size below two to the continuum admitting countable traces. -/
@[expose] public def Hypothesis : Prop :=
  ∃ X : Type, #X < 2 ^ 𝔠 ∧ Traces X

section
variable {X : Type} {K : Z} (e : Coding X K)

include e in
private theorem coding_size : ZFSet.card K = #X := by
  rw [← mk_univ]
  exact card_eq_of_mem_iff_image e.inj fun x ↦ ⟨fun hx ↦
    let ⟨a, ha⟩ := e.onto x hx
    ⟨a, trivial, ha⟩, fun ⟨a, _, h⟩ ↦ h ▸ e.mem a⟩

include e in
private theorem trace_univ : TraceIn Set.univ ZFSet.omega K ↔ Traces X := by
  constructor
  · intro h R
    let A := ZFSet.range fun p : {p : X × X // R p.1 p.2} ↦
      ZFSet.pair (e.enc p.val.1) (e.enc p.val.2)
    have ha (x i : X) : ZFSet.pair (e.enc x) (e.enc i) ∈ A ↔ R x i := by
      rw [ZFSet.mem_range]
      constructor
      · rintro ⟨⟨⟨y, j⟩, hj⟩, h⟩
        obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
        cases e.inj h₁
        cases e.inj h₂
        exact hj
      exact fun hi ↦ ⟨⟨(x, i), hi⟩, rfl⟩
    obtain ⟨L, _, hl⟩ := h A trivial
    have cnt {S : Set X} (hc : S.Countable) : HasInjectionIn Set.univ (e.image S) ZFSet.omega :=
      hasInjectionIn_univ_iff.mpr (by
        rw [coding_size (e.restrict S), card_omega]; exact hc.le_aleph0)
    refine ⟨e.pre L, fun E he T ht ↦ ?_⟩
    obtain ⟨x, hx, hn, hs⟩ :=
      hl _ trivial (e.image_sub E) (cnt he) _ trivial (e.image_sub T) (cnt ht)
    obtain ⟨x, rfl⟩ := e.onto x hx
    exact ⟨x, fun h ↦ hn (e.mem_image.mpr h), fun i hi ↦
      (hs _ (e.mem_image.mpr hi)).trans (ha x i)⟩
  intro h R _
  obtain ⟨L, hl⟩ := h fun x i ↦ ZFSet.pair (e.enc x) (e.enc i) ∈ R
  have cnt {S : Z} (hs : S ⊆ K) (hc : HasInjectionIn Set.univ S ZFSet.omega) :
      (e.pre S).Countable := by
    rw [hasInjectionIn_univ_iff, coding_size (e.fibre S hs), card_omega] at hc
    exact mk_le_aleph0_iff.mp hc
  refine ⟨e.image L, trivial, fun E _ he hc T _ ht hct ↦ ?_⟩
  obtain ⟨x, hx, hs⟩ := hl _ (cnt he hc) _ (cnt ht hct)
  refine ⟨_, e.mem x, hx, fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := e.onto i (he hi)
  exact e.mem_image.trans (hs i hi)

end

private theorem faithful : ModelClaim Set.univ ↔ Hypothesis := by
  have size (K : Z) : (¬ HasInjectionIn Set.univ
      (powersetIn Set.univ (powersetIn Set.univ ZFSet.omega)) K) ↔ K.card < 2 ^ 𝔠 := by
    rw [hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
      ZFSet.card_powerset, ZFSet.card_powerset, card_omega, two_power_aleph0, not_le]
  constructor
  · rintro ⟨K, _, hs, ht⟩
    let e := Coding.small K
    exact ⟨_, (coding_size e) ▸ (size K).mp hs, (trace_univ e).mp ht⟩
  rintro ⟨X, hs, ht⟩
  have hinj : Function.Injective fun x : X ↦ (Ordinal.typein WellOrderingRel x).toZFSet :=
    Ordinal.toZFSet_injective.comp (Ordinal.typein_injective _)
  let e := Coding.ofInjection hinj
  exact ⟨_, trivial, (size _).mpr (by rwa [coding_size e]), (trace_univ e).mpr ht⟩

/-- Relative consistency of countable traces at a size below two to the continuum.
First force diamond with a small poset, preserving supercompactness. Then use
countable partial functions with enough coordinates for the ultrapower. -/
public def consistent : ConsistentRelativeToSupercompact Hypothesis where
  sentence := sentence.choose
  isSentence := sentence.choose_spec.1
  faithful := (sentence.choose_spec.2 Set.univ).trans faithful
  model M κ h := by
    obtain ⟨P, _, hg, _, hs, hd, _⟩ := exists_supercompact_coherent_souslin M h
    obtain ⟨N, hn⟩ := model_ch hs (diamondIn_implies_chIn hd)
    exact ⟨N, (sentence.choose_spec.2 N.carrier).mpr hn⟩

open LindelofSubbase CardinalInvariantsAndPartitions

private theorem uncountable {X : Type} (h : Traces X) : ℵ₀ < #X := by
  by_contra! hh
  obtain ⟨_, ht⟩ := h (fun _ _ ↦ False)
  obtain ⟨x, hx, _⟩ := ht ∅ countable_empty univ (mk_le_aleph0_iff.mp (mk_univ.trans_le hh))
  exact hx trivial

private theorem obstruction {X : Type} [TopologicalSpace X] [DiscreteTopology X]
    (h : Traces X) (𝒮 : Set (Set X))
    (hs : ∀ U : Set X, IsOpen U → ∀ x ∈ U, ∃ F : Finset (Set X),
      (↑F : Set (Set X)) ⊆ 𝒮 ∧ x ∈ ⋂ S ∈ F, S ∧ (⋂ S ∈ F, S) ⊆ U)
    (hc : ∀ 𝒰 ⊆ 𝒮, ⋃₀ 𝒰 = Set.univ → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = Set.univ) : False := by
  choose F hF hmem hi using fun x : X ↦ hs {x} (isOpen_discrete _) x rfl
  let D := ⋃ x, (↑(F x) : Set (Set X))
  have hX := (uncountable h).le
  have hd : #D ≤ #X := (mk_iUnion_le _).trans
    (mul_le_of_le hX le_rfl (ciSup_le' fun x ↦ (F x).countable_toSet.le_aleph0.trans hX))
  obtain ⟨e⟩ := (show Nonempty (D ↪ X) from hd)
  let R (x i : X) := ∃ a : D, e a = i ∧ x ∈ a.val
  obtain ⟨L, hl⟩ := h R
  let z := {U | ∃ a : D, a.val = U ∧ e a ∈ L}
  have hz (E : Set (Set X)) (hE : E ⊆ D) (he : E.Countable) (T : Set X) (ht : T.Countable) :
      ∃ x ∉ T, ∀ U ∈ E, x ∈ U ↔ U ∈ z := by
    have hpre : (Subtype.val ⁻¹' E : Set D).Countable :=
      he.preimage Subtype.val_injective
    obtain ⟨x, hx, he'⟩ := hl _ (hpre.image e) _ ht
    refine ⟨x, hx, fun U hu ↦ ?_⟩
    let a : D := ⟨U, hE hu⟩
    have ha := he' (e a) ⟨a, hu, rfl⟩
    constructor
    · intro hm
      exact ⟨a, rfl, ha.mpr ⟨a, rfl, hm⟩⟩
    rintro ⟨b, rfl, hb⟩
    obtain ⟨c, hc', hx'⟩ := ha.mp hb
    exact congrArg Subtype.val (e.injective hc') ▸ hx'
  have hsub : D \ z ⊆ 𝒮 := sdiff_subset.trans (iUnion_subset hF)
  have hcov : ⋃₀ (D \ z) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    have hfd : (↑(F x) : Set (Set X)) ⊆ D := subset_iUnion (fun i ↦ (↑(F i) : Set (Set X))) x
    obtain ⟨y, hy, he⟩ := hz _ hfd (F x).countable_toSet {x} (countable_singleton _)
    by_contra hn
    apply hy
    apply hi x
    refine mem_iInter₂.mpr fun U hu ↦ (he U hu).mpr ?_
    by_contra hnz
    exact hn ⟨U, ⟨hfd hu, hnz⟩, mem_iInter₂.mp (hmem x) U hu⟩
  obtain ⟨V, hV, hv, he⟩ := hc _ hsub hcov
  obtain ⟨y, _, hy⟩ := hz V (hV.trans sdiff_subset) hv ∅ countable_empty
  obtain ⟨U, hu, hyu⟩ := mem_sUnion.mp (he.symm ▸ mem_univ y)
  exact (hV hu).2 ((hy U hu).mp hyu)

/-- A discrete space of the size in the trace hypothesis has no Lindelöf
subbase. Two applications of the powerset construction produce a larger
discrete space that has one. -/
public theorem proved (h : Hypothesis) : SubbaseLindelofDiscreteMonotonicity := by
  obtain ⟨X, hlt, h⟩ := h
  let : TopologicalSpace X := ⊥
  let : DiscreteTopology X := ⟨rfl⟩
  let : TopologicalSpace (Set (Set ℕ)) := ⊥
  have hB : HasFamily (Set (Set ℕ)) := (hasFamily_of_countable (X := ℕ)).powerset.powerset
  obtain ⟨𝒮, hs, hc⟩ := hB.exists_subbase
  refine ⟨X, Set (Set ℕ), ⊥, ⊥, ⟨rfl⟩, ⟨rfl⟩, uncountable h, ?_,
    ⟨𝒮, fun U _ ↦ hs U, hc⟩, ?_⟩
  · rw [mk_set, mk_set, mk_nat]
    exact hlt
  rintro ⟨𝒯, ht, hl⟩
  exact obstruction h 𝒯 ht hl

end TopologyByExample.OpenProblems.Resolved.TbeOp4830
