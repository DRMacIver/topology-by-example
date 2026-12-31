/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Internal
import TopologyByExample.Forcing.Cardinals.Powerset
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Ordinal lists of splitting and covering witnesses under CH

Number the tests by countable ordinals. At each ordinal choose a common witness
for all earlier tests. The resulting list meets each test on a final segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {A T W I D C f : ZFSet.{u}}

/-- Enumerate a countable family of subsets of `W` in rows, adjoining `W` to
allow the family to be empty. -/
private theorem list_countable (hw : W ∈ V) (ht : T ∈ V) (hc : IsCountableIn V T) :
    ∃ R ∈ V, R ⊆ ZFSet.prod ZFSet.omega W ∧
      (∀ i ∈ ZFSet.omega, ∃ X ∈ insert W T, ∀ k ∈ W, k ∈ X ↔ ZFSet.pair i k ∈ R) ∧
      ∀ X ∈ T, ∃ i ∈ ZFSet.omega, ∀ k ∈ W, k ∈ X ↔ ZFSet.pair i k ∈ R := by
  have ha := insert_mem hw ht
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn ha omega_mem
    (ZFSet.mem_insert W T) (isCountableIn_insert hw ht hc)
  let P (p : ZFSet.{u}) := ∃ i ∈ ZFSet.omega, ∃ X ∈ insert W T,
    ZFSet.pair i X ∈ e ∧ ∃ k ∈ X, p = ZFSet.pair i k
  have hd : Definable1 V P := by unfold P; zfdef
  let R := ZFSet.sep P (ZFSet.prod ZFSet.omega W)
  have hr (i) (hi : i ∈ ZFSet.omega) (X) (hx : X ∈ insert W T) (he' : ZFSet.pair i X ∈ e)
      (k) (hk : k ∈ W) : k ∈ X ↔ ZFSet.pair i k ∈ R := by
    constructor
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hk⟩,
        i, hi, X, hx, he', k, h, rfl⟩
    · intro h
      obtain ⟨-, j, -, Y, -, hy, l, hl, heq⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (isFunction_of_isFunc hef).2 _ _ _ hy he' ▸ hl
  refine ⟨R, sep_mem_of_definable hd (prod_mem omega_mem hw), ZFSet.sep_subset,
    fun i hi ↦ ?_, fun X hx ↦ ?_⟩
  · have hx := apply_mem_codomain hef hi
    exact ⟨_, hx, hr i hi _ hx (pair_apply_mem_of_isFunc hef hi)⟩
  · have hx' := ZFSet.mem_insert_of_mem W hx
    obtain ⟨i, hi, he'⟩ := hes X hx'
    exact ⟨i, hi, hr i hi X hx' he'⟩

/-- If each countable subfamily of tests has one common witness, there is
a list of witnesses that eventually meets every test. -/
private theorem eventual_rows (hCH : CHIn V) (hw : W ∈ V) (hwc : IsCountableIn V W)
    (ha : A ∈ V) (hs : A ⊆ powersetIn V W) (hd : D ∈ V)
    {Q : ZFSet.{u} → ZFSet.{u} → Prop} (hq : Definable2 V Q)
    (h : ∀ T ∈ V, IsCountableIn V T → T ⊆ A → ∃ d ∈ D, ∀ X ∈ T, Q X d) :
    ∃ L ∈ V, (∀ η ∈ aleph1In V, ∃ d ∈ D, ∀ k ∈ ZFSet.omega, k ∈ d ↔ ZFSet.pair η k ∈ L) ∧
      ∀ X ∈ A, ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η →
        ∃ d ∈ D, (∀ k ∈ ZFSet.omega, k ∈ d ↔ ZFSet.pair η k ∈ L) ∧ Q X d := by
  have h1 := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hinj := hasInjectionIn_trans ha (powersetIn_mem hw) h1 (hasInjectionIn_of_subset ha hs)
    (hasInjectionIn_trans (powersetIn_mem hw) (powersetIn_mem hω) h1
      (hasInjectionIn_powersetIn_of_hasInjectionIn hw hω hwc) hCH)
  obtain ⟨e, he, hef, hei⟩ := hinj
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 hd
    (P := fun η d ↦ ∀ X ∈ A, (∃ ξ ∈ η, ZFSet.pair X ξ ∈ e) → Q X d) (by zfdef [hq])
    fun η hη ↦ by
      have hηV := trans h1 hη
      let T := ZFSet.sep (fun X ↦ ∃ ξ ∈ η, ZFSet.pair X ξ ∈ e) A
      have ht : T ∈ V := sep_mem_of_definable (by zfdef) ha
      have hτι : HasInjectionIn V T η := hasInjectionIn_of_selector ht hηV
        (P := fun X ξ ↦ ZFSet.pair X ξ ∈ e) (by zfdef) (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
        fun X hx Y hy ξ hξ ↦ hei X (ZFSet.mem_sep.mp hx).1 Y (ZFSet.mem_sep.mp hy).1
          ξ (isOrdinal_aleph1In.isTransitive _ hη hξ)
      have htc := hasInjectionIn_trans ht hηV hω hτι (isCountableIn_of_mem_aleph1In hη)
      obtain ⟨d, hd, hQ⟩ := h T ht htc ZFSet.sep_subset
      exact ⟨d, hd, fun X hx he' ↦ hQ X (ZFSet.mem_sep.mpr ⟨hx, he'⟩)⟩
  let P (p : ZFSet.{u}) := ∃ η ∈ aleph1In V, ∃ d ∈ D,
    ZFSet.pair η d ∈ g ∧ ∃ k ∈ d, p = ZFSet.pair η k
  have hp : Definable1 V P := by unfold P; zfdef
  let L := ZFSet.sep P (ZFSet.prod (aleph1In V) ZFSet.omega)
  have hl (η) (hη : η ∈ aleph1In V) (k) (hk : k ∈ ZFSet.omega) :
      k ∈ apply g η ↔ ZFSet.pair η k ∈ L := by
    constructor
    · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hη, hk⟩, η, hη, _,
        apply_mem_codomain hgf hη, pair_apply_mem_of_isFunc hgf hη, k, h, rfl⟩
    · intro h
      obtain ⟨-, ξ, -, d, -, hd', l, hl, heq⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact (pair_mem_iff_eq_apply hgf hη).mp hd' ▸ hl
  refine ⟨L, sep_mem_of_definable hp (prod_mem h1 hω),
    fun η hη ↦ ⟨_, apply_mem_codomain hgf hη, hl η hη⟩, fun X hx ↦ ?_⟩
  exact ⟨_, apply_mem_codomain hef hx, fun η hη hlt ↦
    ⟨_, apply_mem_codomain hgf hη, hl η hη,
      hgs η hη X hx ⟨_, hlt, pair_apply_mem_of_isFunc hef hx⟩⟩⟩

private theorem enlarge {P Q : ZFSet.{u} → Prop} (hp : Positive I P)
    (h : ∀ k ∈ ZFSet.omega, P k → Q k) : Positive I Q := by
  rintro ⟨Y, hy, hY⟩
  exact hp ⟨Y, hy, fun k hk hpk ↦ hY k hk (h k hk hpk)⟩

/-- Under CH a splitting family admits an ordinal list whose rows eventually
meet every positive set in a positive set. -/
public theorem split_list (hCH : CHIn V) (hI : I ∈ V) (hD : D ∈ V) (h : SplitsIn V I D) :
    ∃ L ∈ V, (∀ η ∈ aleph1In V, ∃ d ∈ D, ∀ k ∈ ZFSet.omega, k ∈ d ↔ ZFSet.pair η k ∈ L) ∧
      ∀ X ∈ V, Positive I (· ∈ X) → ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η →
        Positive I fun k ↦ k ∈ X ∧ ZFSet.pair η k ∈ L := by
  have hw := omega_mem (M := V)
  let Q (X d : ZFSet.{u}) := Positive I (· ∈ X) → Positive I fun k ↦ k ∈ X ∧ k ∈ d
  have hq : Definable2 V Q := by unfold Q Positive; zfdef
  obtain ⟨L, hl, hrows, ht⟩ := eventual_rows hCH hw isCountableIn_omega
    (powersetIn_mem hw) (fun _ h ↦ h) hD hq fun T ht hc _ ↦ by
      obtain ⟨R, hr, -, -, he⟩ := list_countable hw ht hc
      obtain ⟨d, hd, hsplit⟩ := h R hr
      refine ⟨d, hd, fun X hx hp ↦ ?_⟩
      obtain ⟨i, hi, hiX⟩ := he X hx
      have hp' := hsplit i hi (enlarge hp fun k hk ↦ (hiX k hk).mp)
      exact enlarge hp' fun k hk h ↦ ⟨(hiX k hk).mpr h.1, h.2⟩
  refine ⟨L, hl, hrows, fun X hx hp ↦ ?_⟩
  have hx' := (mem_powersetIn hw).mpr ⟨inter_mem hx hw, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  obtain ⟨ξ, hξ, hh⟩ := ht _ hx'
  refine ⟨ξ, hξ, fun η hη hlt ↦ ?_⟩
  obtain ⟨d, -, he, hQ⟩ := hh η hη hlt
  have hp' := hQ (enlarge hp fun _ hk h ↦ ZFSet.mem_inter.mpr ⟨h, hk⟩)
  exact enlarge hp' fun k hk h ↦ ⟨(ZFSet.mem_inter.mp h.1).1, (he k hk).mp h.2⟩

/-- Under CH a covering family admits an ordinal list whose rows eventually
give a positive witness for every large relation and every natural lower bound.
All witnesses use only natural numbers because the test relation is restricted
to triples of natural numbers. -/
public theorem cover_list (hCH : CHIn V) (hI : I ∈ V) (hC : C ∈ V) (hf : f ∈ V)
    (h : CoversIn V I C f) :
    ∃ L ∈ V, (∀ η ∈ aleph1In V, ∃ c ∈ C, ∀ k ∈ ZFSet.omega, k ∈ c ↔ ZFSet.pair η k ∈ L) ∧
      ∀ R ∈ V, (Large f fun a b ↦ ZFSet.pair a b ∈ R) →
        ∃ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ξ ∈ η → ∀ m ∈ ZFSet.omega,
          Positive I fun a ↦ ∃ b ∈ ZFSet.omega, m ∈ b ∧ ZFSet.pair η b ∈ L ∧
            ZFSet.pair a b ∈ R := by
  have hw := omega_mem (M := V)
  let W := ZFSet.prod (ZFSet.omega : ZFSet.{u}) ZFSet.omega
  have hw2 : W ∈ V := prod_mem hw hw
  let A := ZFSet.sep (fun X ↦ Large f fun a b ↦ ZFSet.pair a b ∈ X) (powersetIn V W)
  have ha : A ∈ V := sep_mem_of_definable (by unfold Large; zfdef) (powersetIn_mem hw2)
  let Q (X c : ZFSet.{u}) := ∀ m ∈ ZFSet.omega, Positive I fun a ↦
    ∃ b ∈ ZFSet.omega, m ∈ b ∧ b ∈ c ∧ ZFSet.pair a b ∈ X
  have hq : Definable2 V Q := by unfold Q Positive; zfdef
  obtain ⟨L, hl, hrows, ht⟩ := eventual_rows hCH hw2
    (isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega) ha
    ZFSet.sep_subset hC hq fun T ht hc hs ↦ by
      obtain ⟨R, hr, hrs, hrow, he⟩ := list_countable hw2 ht hc
      have hlarge (i) (hi : i ∈ ZFSet.omega) :
          Large f fun a b ↦ ZFSet.pair i (ZFSet.pair a b) ∈ R := by
        obtain ⟨X, hx, heq⟩ := hrow i hi
        have hX : Large f fun a b ↦ ZFSet.pair a b ∈ X := by
          rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
          · exact fun _ ha _ hb _ _ _ ↦ .inl (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)
          · exact (ZFSet.mem_sep.mp (hs hx)).2
        exact fun a ha b hb z hz hf' ↦ (hX a ha b hb z hz hf').imp
          (heq _ (ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩)).mp
          (heq _ (ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩)).mp
      obtain ⟨c, hc, hcover⟩ := h R hr hlarge
      refine ⟨c, hc, fun X hx m hm ↦ ?_⟩
      obtain ⟨i, hi, hiX⟩ := he X hx
      refine enlarge (hcover i hi m hm) ?_
      rintro a _ ⟨b, hbc, hmb, hpair⟩
      have hab := (ZFSet.pair_mem_prod.mp (hrs hpair)).2
      exact ⟨b, (ZFSet.pair_mem_prod.mp hab).2, hmb, hbc, (hiX _ hab).mpr hpair⟩
  refine ⟨L, hl, hrows, fun R hr hR ↦ ?_⟩
  have hx : R ∩ W ∈ A := by
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw2).mpr
      ⟨inter_mem hr hw2, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩, fun a ha b hb z hz hf' ↦ ?_⟩
    exact (hR a ha b hb z hz hf').imp
      (fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩⟩)
      (fun h ↦ ZFSet.mem_inter.mpr ⟨h, ZFSet.pair_mem_prod.mpr ⟨ha, hz⟩⟩)
  obtain ⟨ξ, hξ, hh⟩ := ht _ hx
  refine ⟨ξ, hξ, fun η hη hlt m hm ↦ ?_⟩
  obtain ⟨c, -, he, hQ⟩ := hh η hη hlt
  refine enlarge (hQ m hm) ?_
  rintro a _ ⟨b, hb, hmb, hbc, hpair⟩
  exact ⟨b, hb, hmb, (he b hb).mp hbc, (ZFSet.mem_inter.mp hpair).1⟩

end TopologyByExample.Forcing.Malykhin
