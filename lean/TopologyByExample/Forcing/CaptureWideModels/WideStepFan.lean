/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPush
public import TopologyByExample.Forcing.CaptureWideModels.WidePresent
public import TopologyByExample.Forcing.CaptureIteration.Row

/-!
# Laver-fan (`L`) successor steps on `PairIter`

We bridge `CaptureIteration.{exists_table, Table, row}` (already generic in
`wide : Bool`!) directly to `PairIter C B f j`:

1. `normPoset P`: order-isomorphic copy of any `P : ForcingPoset M.carrier`
   satisfying `(normPoset P).one = ∅` (via the injective map
   `p ↦ if p = P.one then ∅ else {p}`), with `normPoset_ccc`, `normPoset_size`,
   and `normName` / `normFilter` transporting `Name`, `IsGeneric`, and `val`.
2. `PairIter.pushFan`: given a `FanName (normPoset I.poset) U`, `CHIn M.carrier`,
   `HasCCC M.carrier I.poset`, and `HasInjectionIn M.carrier I.poset.P (aleph1In M.carrier)`,
   constructs a `Table (normPoset I.poset) m U X true` via
   `CaptureIteration.exists_table` and extends `I` by the corresponding
   `PairLaw`-verified row at coordinate `j ∈ C.κ`.
3. `PairIter.pushFan_of_serve`: packages `wide_serve_graph` + `FanName` into
   a single `L`-step pushing a prediction or graph-coding request onto `I`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureIteration CaptureIteration.Plan
open CaptureTheta CaptureVertices CaptureTraces

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {j f m U X : ZFSet.{u}}

/-! ### 1. Normalizing `P.one` to `∅` -/

/-- Elementwise encoding `p ↦ if p = one then ∅ else {p}` sending `one` to `∅`. -/
def normElem (one p : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (p = one)
  if p = one then ∅ else {p}

/-- `normElem one` is injective on all sets. -/
theorem normElem_inj {one p q : ZFSet.{u}} (h : normElem one p = normElem one q) :
    p = q := by
  unfold normElem at h
  by_cases hp : p = one <;> by_cases hq : q = one
  · exact hp.trans hq.symm
  · simp only [hp, hq, ↓reduceIte] at h
    exact (ZFSet.notMem_empty q (h.symm ▸ ZFSet.mem_singleton.mpr rfl)).elim
  · simp only [hp, hq, ↓reduceIte] at h
    exact (ZFSet.notMem_empty p (h ▸ ZFSet.mem_singleton.mpr rfl)).elim
  · simp only [hp, hq, ↓reduceIte] at h
    exact ZFSet.singleton_injective h

/-- Decode `normElem one p` back to `p`. -/
def unnormElem (one x : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (x = ∅)
  if x = ∅ then one else ZFSet.sUnion x

/-- `unnormElem` is a left inverse of `normElem`. -/
theorem unnormElem_normElem (one p : ZFSet.{u}) :
    unnormElem one (normElem one p) = p := by
  unfold normElem unnormElem
  by_cases hp : p = one
  · simp [hp]
  · have hne : ({p} : ZFSet.{u}) ≠ ∅ := fun h ↦
      ZFSet.notMem_empty p (h ▸ ZFSet.mem_singleton.mpr rfl)
    simp only [hp, hne, ↓reduceIte]
    ext z; rw [ZFSet.mem_sUnion]; constructor
    · rintro ⟨y, hy, hz⟩; rw [ZFSet.mem_singleton.mp hy] at hz; exact hz
    · intro hz; exact ⟨p, ZFSet.mem_singleton.mpr rfl, hz⟩

/-- Normalized domain `{ normElem P.one p | p ∈ P.P }`. -/
def normDom (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x = ∅ ∨ ∃ p ∈ P.P, p ≠ P.one ∧ x = {p})
    (insert ∅ (ZFSet.powerset P.P))

/-- Membership in `normDom P`. -/
theorem mem_normDom {P : ForcingPoset M.carrier} {x : ZFSet.{u}} :
    x ∈ normDom P ↔ ∃ p ∈ P.P, x = normElem P.one p := by
  rw [normDom, ZFSet.mem_sep]
  constructor
  · rintro ⟨_, rfl | ⟨p, hp, hne, rfl⟩⟩
    · exact ⟨P.one, P.one_mem_P, by simp [normElem]⟩
    · exact ⟨p, hp, by simp [normElem, hne]⟩
  · rintro ⟨p, hp, rfl⟩
    by_cases h : p = P.one
    · simp only [normElem, h, ↓reduceIte]
      exact ⟨ZFSet.mem_insert _ _, .inl trivial⟩
    · simp only [normElem, h, ↓reduceIte]
      exact ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_powerset.mpr fun _ hz ↦
        (ZFSet.mem_singleton.mp hz) ▸ hp), .inr ⟨p, hp, h, rfl⟩⟩

/-- First-order definability of `x = normElem one p`. -/
private theorem def_normElem_eq (one : ZFSet.{u}) (hone : one ∈ M.carrier) :
    Definable2 M.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have hsing : Definable2 M.carrier fun x p ↦ ∀ z ∈ M.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 M.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M.carrier, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    dsimp only; rw [hs_iff]
    unfold normElem; split_ifs with h <;> simp [h]

/-- `normDom P` belongs to `M.carrier`. -/
theorem normDom_mem (P : ForcingPoset M.carrier) : normDom P ∈ M.carrier := by
  have _ := P.P_mem; have hne := def_normElem_eq P.one P.one_mem
  let hS := ZFSet.sep (fun x ↦ ∃ p ∈ P.P, x = normElem P.one p)
    (insert ∅ (powersetIn M.carrier P.P))
  have heq : normDom P = hS := by
    ext x; rw [mem_normDom, ZFSet.mem_sep]
    constructor
    · rintro ⟨p, hp, rfl⟩
      by_cases h : p = P.one
      · exact ⟨by simp only [normElem, h, ↓reduceIte]; exact ZFSet.mem_insert _ _,
          p, hp, by simp [normElem, h]⟩
      · refine ⟨ZFSet.mem_insert_of_mem _ ((mem_powersetIn P.P_mem).mpr ?_), p, hp, rfl⟩
        simp only [normElem, h, ↓reduceIte]
        exact ⟨singleton_mem (TransitiveModel.trans P.P_mem hp),
          fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hp⟩
    · exact And.right
  rw [heq]
  exact sep_mem_of_definable (by zfdef [hne]) (insert_mem (empty_mem _) (powersetIn_mem P.P_mem))

/-- Order-isomorphic copy of `P` with top element `∅`. -/
def normPoset (P : ForcingPoset M.carrier) : ForcingPoset M.carrier where
  P := normDom P
  le := ZFSet.pairSep (fun x y ↦
    ∃ p ∈ P.P, ∃ q ∈ P.P, x = normElem P.one p ∧ y = normElem P.one q ∧ P.Le p q)
    (normDom P) (normDom P)
  one := ∅
  P_mem := normDom_mem P
  le_mem := by
    have _ := P.P_mem; have hne := def_normElem_eq P.one P.one_mem
    have hd : Definable2 M.carrier fun x y ↦
        ∃ p ∈ P.P, ∃ q ∈ P.P, x = normElem P.one p ∧ y = normElem P.one q ∧ P.Le p q := by
      zfdef [CapturePatterns.le_def P, hne]
    exact pairSep_mem hd (normDom_mem P) (normDom_mem P)
  one_mem := empty_mem _
  one_mem_P := mem_normDom.mpr ⟨P.one, P.one_mem_P, by simp [normElem]⟩
  le_subset := Filling.pairSep_subset
  le_refl := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    exact Filling.pair_mem_pairSep.mpr ⟨hx, hx, p, hp, p, hp, rfl, rfl, P.le_refl p hp⟩
  le_trans := fun x y z hxy hyz ↦ by
    obtain ⟨hx, _, p₁, hp₁, q₁, hq₁, rfl, he₁, hl₁⟩ := Filling.pair_mem_pairSep.mp hxy
    obtain ⟨_, hz, p₂, hp₂, q₂, hq₂, he₂, rfl, hl₂⟩ := Filling.pair_mem_pairSep.mp hyz
    have hqp : q₁ = p₂ := normElem_inj (he₁.symm.trans he₂)
    subst hqp
    exact Filling.pair_mem_pairSep.mpr ⟨hx, hz, p₁, hp₁, q₂, hq₂, rfl, rfl, hl₁.trans hl₂⟩
  le_one := fun x hx ↦ by
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
    exact Filling.pair_mem_pairSep.mpr
      ⟨hx, mem_normDom.mpr ⟨P.one, P.one_mem_P, by simp [normElem]⟩,
       p, hp, P.one, P.one_mem_P, rfl, by simp [normElem], P.le_one p hp⟩

/-- `(normPoset P).one = ∅`. -/
theorem normPoset_one (P : ForcingPoset M.carrier) : (normPoset P).one = ∅ := rfl

/-- Ordering in `normPoset P` mirrors `P.Le`. -/
theorem normPoset_le {P : ForcingPoset M.carrier} {p q : ZFSet.{u}}
    (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (normPoset P).Le (normElem P.one p) (normElem P.one q) ↔ P.Le p q := by
  constructor
  · intro h
    obtain ⟨_, _, p', _, q', _, h1, h2, hle⟩ := Filling.pair_mem_pairSep.mp h
    rw [normElem_inj h1, normElem_inj h2]; exact hle
  · intro h
    exact Filling.pair_mem_pairSep.mpr
      ⟨mem_normDom.mpr ⟨p, hp, rfl⟩, mem_normDom.mpr ⟨q, hq, rfl⟩, p, hp, q, hq, rfl, rfl, h⟩

/-- Compatibility in `normPoset P` mirrors `P.Compat`. -/
theorem normPoset_compat {P : ForcingPoset M.carrier} {p q : ZFSet.{u}}
    (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (normPoset P).Compat (normElem P.one p) (normElem P.one q) ↔ P.Compat p q := by
  constructor
  · rintro ⟨w, hw, hwp, hwq⟩
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp hw
    exact ⟨r, hr, (normPoset_le hr hp).mp hwp, (normPoset_le hr hq).mp hwq⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    exact ⟨normElem P.one r, mem_normDom.mpr ⟨r, hr, rfl⟩,
      (normPoset_le hr hp).mpr hrp, (normPoset_le hr hq).mpr hrq⟩

/-- `HasCCC` transfers to `normPoset P`. -/
theorem normPoset_ccc {P : ForcingPoset M.carrier} (hc : HasCCC M.carrier P) :
    HasCCC M.carrier (normPoset P) := by
  intro A hA hanti
  have hS_m : ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P ∈ M.carrier := by
    have hne := def_normElem_eq P.one P.one_mem
    have hd : Definable1 M.carrier fun p ↦ ∃ x ∈ A, x = normElem P.one p := by zfdef [hne]
    exact sep_mem_of_definable (hd.of_iff fun ρ _ ↦
      ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨normElem P.one (ρ 0), hx, rfl⟩⟩) P.P_mem
  have hS_cnt := hc _ hS_m
    ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, fun p hp q hq hne hcomp ↦
      hanti.2 _ (ZFSet.mem_sep.mp hp).2 _ (ZFSet.mem_sep.mp hq).2
        (fun he ↦ hne (normElem_inj he))
        ((normPoset_compat (ZFSet.mem_sep.mp hp).1 (ZFSet.mem_sep.mp hq).1).mpr hcomp)⟩
  let g := ZFSet.pairSep (fun x p ↦ x = normElem P.one p) A
    (ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P)
  have hg_m : g ∈ M.carrier :=
    pairSep_mem (def_normElem_eq P.one P.one_mem) hA hS_m
  have hg_inj : IsInjection A (ZFSet.sep (fun p ↦ normElem P.one p ∈ A) P.P) g := by
    refine ⟨⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩, fun x₁ _ x₂ _ p _ h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_normDom.mp (hanti.1 hx)
      exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hx, ZFSet.mem_sep.mpr ⟨hp, hx⟩, rfl⟩,
        fun _ hq ↦ normElem_inj (Filling.pair_mem_pairSep.mp hq).2.2.symm⟩
    · exact (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm
  exact hasInjectionIn_trans hA hS_m omega_mem ⟨g, hg_m, hg_inj⟩ hS_cnt

/-- Cardinality bound transfers to `normPoset P`. -/
theorem normPoset_size {P : ForcingPoset M.carrier}
    (hs : HasInjectionIn M.carrier P.P (aleph1In M.carrier)) :
    HasInjectionIn M.carrier (normPoset P).P (aleph1In M.carrier) := by
  let g := ZFSet.pairSep (fun x p ↦ x = normElem P.one p) (normPoset P).P P.P
  have hg_m : g ∈ M.carrier :=
    pairSep_mem (def_normElem_eq P.one P.one_mem) (normDom_mem P) P.P_mem
  have hg_inj : IsInjection (normPoset P).P P.P g := by
    refine ⟨⟨Filling.pairSep_subset, fun x hx ↦ ?_⟩, fun x₁ _ x₂ _ p _ h1 h2 ↦ ?_⟩
    · obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hx, hp, rfl⟩,
        fun _ hq ↦ normElem_inj (Filling.pair_mem_pairSep.mp hq).2.2.symm⟩
    · exact (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm
  exact hasInjectionIn_trans (normDom_mem P) P.P_mem aleph1In_mem ⟨g, hg_m, hg_inj⟩ hs

/-- Push a generic filter from `P` forward to `normPoset P`. -/
def normFilter (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { x | ∃ p ∈ G, x = normElem P.one p }

/-- `normFilter P G` is generic for `normPoset P` whenever `G` is generic for `P`. -/
theorem normFilter_generic {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) :
    IsGeneric (normPoset P) (normFilter P G) := by
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩; exact mem_normDom.mpr ⟨p, hG.subset hp, rfl⟩
  · exact ⟨P.one, hG.one_mem, by simp [normElem, normPoset_one]⟩
  · rintro _ _ ⟨p, hp, rfl⟩ hy hle
    obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hy
    exact ⟨q, hG.upward hp hq ((normPoset_le (hG.subset hp) hq).mp hle), rfl⟩
  · rintro _ _ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
    obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
    exact ⟨normElem P.one r, ⟨r, hr, rfl⟩,
      (normPoset_le (hG.subset hr) (hG.subset hp)).mpr hrp,
      (normPoset_le (hG.subset hr) (hG.subset hq)).mpr hrq⟩
  · intro D hDm hDd
    let D₀ := ZFSet.sep (fun p ↦ normElem P.one p ∈ D) P.P
    have hD₀m : D₀ ∈ M.carrier := by
      have hne := def_normElem_eq P.one P.one_mem
      have hd : Definable1 M.carrier fun p ↦ ∃ x ∈ D, x = normElem P.one p := by zfdef [hne]
      exact sep_mem_of_definable (hd.of_iff fun ρ _ ↦
        ⟨fun ⟨_, hx, he⟩ ↦ he ▸ hx, fun hx ↦ ⟨normElem P.one (ρ 0), hx, rfl⟩⟩) P.P_mem
    have hD₀d : P.IsDense D₀ := fun p hp ↦ by
      obtain ⟨x, hxD, hxp⟩ := hDd (normElem P.one p) (mem_normDom.mpr ⟨p, hp, rfl⟩)
      obtain ⟨q, hq, rfl⟩ := mem_normDom.mp hxp.mem_left
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hxD⟩, (normPoset_le hq hp).mp hxp⟩
    obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D₀ hD₀m hD₀d
    exact ⟨normElem P.one p, ⟨p, hpG, rfl⟩, (ZFSet.mem_sep.mp hpD).2⟩

/-- Pulling a generic filter from `normPoset P` back to `P`. -/
def unnormFilter (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p ∈ P.P | normElem P.one p ∈ H }

/-- `unnormFilter P H` is generic for `P` whenever `H` is generic for `normPoset P`. -/
theorem unnormFilter_generic {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (normPoset P) H) :
    IsGeneric P (unnormFilter P H) := by
  refine ⟨⟨fun _ h ↦ h.1, ⟨P.one_mem_P, by simpa [normElem, normPoset_one] using hH.one_mem⟩,
    ?_, ?_⟩, ?_⟩
  · intro p q hp hq hle
    exact ⟨hq, hH.upward hp.2 (mem_normDom.mpr ⟨q, hq, rfl⟩)
      ((normPoset_le hp.1 hq).mpr hle)⟩
  · intro p q hp hq
    obtain ⟨w, hw, hwp, hwq⟩ := hH.directed hp.2 hq.2
    obtain ⟨r, hr, rfl⟩ := mem_normDom.mp (hH.subset hw)
    exact ⟨r, ⟨hr, hw⟩, (normPoset_le hr hp.1).mp hwp, (normPoset_le hr hq.1).mp hwq⟩
  · intro D hDm hDd
    let D' := ZFSet.sep (fun x ↦ ∃ p ∈ D, x = normElem P.one p) (normPoset P).P
    have hD'm : D' ∈ M.carrier := by
      have hne := def_normElem_eq P.one P.one_mem
      exact sep_mem_of_definable (by zfdef [hne]) (normDom_mem P)
    have hD'd : (normPoset P).IsDense D' := fun x hx ↦ by
      obtain ⟨p, hp, rfl⟩ := mem_normDom.mp hx
      obtain ⟨q, hqD, hqp⟩ := hDd p hp
      exact ⟨normElem P.one q, ZFSet.mem_sep.mpr ⟨mem_normDom.mpr ⟨q, hqp.mem_left, rfl⟩,
        q, hqD, rfl⟩, (normPoset_le hqp.mem_left hp).mpr hqp⟩
    obtain ⟨x, hxH, hxD⟩ := hH.meets_dense D' hD'm hD'd
    obtain ⟨_, p, hpD, rfl⟩ := ZFSet.mem_sep.mp hxD
    have hpP : p ∈ P.P := by
      obtain ⟨q, hq, heq⟩ := mem_normDom.mp (hH.subset hxH)
      exact normElem_inj heq ▸ hq
    exact ⟨p, ⟨hpP, hxH⟩, hpD⟩

/-- Round-trip identity `normFilter P (unnormFilter P H) = H`. -/
theorem normFilter_unnormFilter {P : ForcingPoset M.carrier} {H : Set ZFSet.{u}}
    (hH : IsGeneric (normPoset P) H) :
    normFilter P (unnormFilter P H) = H := by
  ext x; constructor
  · rintro ⟨p, hp, rfl⟩; exact hp.2
  · intro hx
    obtain ⟨p, hp, rfl⟩ := mem_normDom.mp (hH.subset hx)
    exact ⟨p, ⟨hp, hx⟩, rfl⟩

/-! ### 2. Pushing a Laver-fan (`L`) row onto `PairIter` -/

/-- Extend `I : PairIter C B f j` by a Laver-fan (`L`) coordinate given any
`FanName (normPoset I.poset) U`, `CHIn M.carrier`, `HasCCC M.carrier I.poset`,
and `|I.poset.P| ≤ ℵ₁`, reusing `CaptureIteration.{exists_table, row}` verbatim. -/
theorem PairIter.pushFan (I : PairIter C B f j) (hj : j ∈ C.κ)
    (hm : Numbering M.carrier m) (H : FanName (normPoset I.poset) U)
    (hCH : CHIn M.carrier) (hccc : HasCCC M.carrier I.poset)
    (hs : HasInjectionIn M.carrier I.poset.P (aleph1In M.carrier)) :
    ∃ X, ∃ _L : Table (normPoset I.poset) m U X true,
      ∃ y ∈ M.carrier,
        PairIter C B (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
        ∀ a ∈ B.P, ∀ u ∈ C.pool j, ∀ e ∈ entries M.carrier true,
          ∀ e' ∈ entries M.carrier true,
          PairTest (insert (ZFSet.pair j y) (restrict f j)) j a u e e' ↔
            ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
              row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true := by
  obtain ⟨X, L⟩ := exists_table (normPoset_one I.poset) hm H hCH
    (normPoset_ccc hccc) (normPoset_size hs) true
  let R := row M.carrier (normPoset I.poset).P (normPoset I.poset).le X true
  have _ : R ∈ M.carrier :=
    row_mem (normPoset I.poset).P_mem (normPoset I.poset).le_mem L.mem true
  let y := ZFSet.sep (fun z ↦ ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true,
    ∃ e' ∈ entries M.carrier true, z = ZFSet.pair p (ZFSet.pair e e') ∧
      ZFSet.pair (normElem I.poset.one p) (ZFSet.pair e e') ∈ R)
    (ZFSet.prod I.poset.P (ZFSet.prod (entries M.carrier true) (entries M.carrier true)))
  have hy_mem : y ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := entries_mem (V := M.carrier) true
    have hne := def_normElem_eq I.poset.one I.poset.one_mem
    have hd : Definable1 M.carrier fun z ↦
        ∃ p ∈ I.poset.P, ∃ e ∈ entries M.carrier true, ∃ e' ∈ entries M.carrier true,
          z = ZFSet.pair p (ZFSet.pair e e') ∧
          ∃ x ∈ (normPoset I.poset).P, x = normElem I.poset.one p ∧
            ZFSet.pair x (ZFSet.pair e e') ∈ R := by
      have _ := (normPoset I.poset).P_mem
      zfdef [hne]
    exact sep_mem_of_definable
      (hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun hp ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ exists_congr fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hr⟩ ↦ he ▸ hr,
           fun hr ↦ ⟨_, mem_normDom.mpr ⟨_, hp, rfl⟩, rfl, hr⟩⟩)
      (prod_mem I.poset.P_mem (prod_mem (entries_mem true) (entries_mem true)))
  have hmem_y : ∀ {a u e e'}, a ∈ B.P → u ∈ C.pool j →
      e ∈ entries M.carrier true → e' ∈ entries M.carrier true →
      (ZFSet.pair (ZFSet.pair a u) (ZFSet.pair e e') ∈ y ↔
        ZFSet.pair (normElem I.poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈ R) := by
    intro a u e e' ha hu he he'
    simp only [y, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, p, _, e₁, _, e₁', _, hp, hr⟩
      obtain ⟨rfl, hpe⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      exact hr
    · intro hr
      exact ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair_mem_prod.mpr ⟨he, he'⟩⟩,
        ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, e, he, e', he', rfl, hr⟩
  have hlaw : PairLaw C B (insert (ZFSet.pair j y) (restrict f j)) j := by
    refine ⟨?_, ?_, ?_, ?_⟩
    · intro a u e ha hu he
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he]
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      exact (L.row_iff hp he he).mpr fun _ _ _ _ hx ↦ hx
    · intro a u e e' e'' ha hu he he' he'' h1 h2
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'']
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he he'] at h1
      rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha (mem_pool.mpr hu) he' he''] at h2
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hu⟩, rfl⟩
      refine (L.row_iff hp he he'').mpr fun G hG hGmem x hx ↦ ?_
      exact (L.row_iff hp he' he'').mp h2 G hG hGmem ((L.row_iff hp he he').mp h1 G hG hGmem hx)
    · intro a b u v e e' hab hu hv huv he he' h1
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_left (mem_pool.mpr hu) he he']
      rw [PairTest, apply_insert_restrict_self_pp I,
        hmem_y hab.mem_right (mem_pool.mpr hv) he he'] at h1
      have hlt : ∀ l ∈ j, apply f l = apply (insert (ZFSet.pair j y) (restrict f j)) l :=
        fun l hl ↦ (apply_insert_restrict_lt_pp I hl).symm
      have hle : I.poset.Le (ZFSet.pair a u) (ZFSet.pair b v) :=
        I.le_iff.mpr ⟨hab.mem_left, mem_pool.mpr hu, hab.mem_right, mem_pool.mpr hv, hab,
          (pairExtends_congr_lt hlt hv).mpr huv⟩
      have hp₁ : ZFSet.pair a u ∈ I.poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hab.mem_left, mem_pool.mpr hu⟩
      have hp₂ : ZFSet.pair b v ∈ I.poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hab.mem_right, mem_pool.mpr hv⟩
      have hnp₁ := mem_normDom.mpr ⟨ZFSet.pair a u, hp₁, rfl⟩
      have hnp₂ := mem_normDom.mpr ⟨ZFSet.pair b v, hp₂, rfl⟩
      refine (L.row_iff hnp₁ he he').mpr fun G hG hGmem ↦ ?_
      exact (L.row_iff hnp₂ he he').mp h1 G hG
        (hG.upward hGmem hnp₂ ((normPoset_le hp₁ hp₂).mpr hle))
    · intro n ξ η hn hξ hη
      obtain ⟨ζ, hζ, hm⟩ := L.meet hn hξ hη
      refine ⟨ζ, hζ, fun a ha u hu ↦ ?_⟩
      have hidx : n ∈ letters M.carrier true := hn
      have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
      have hηe : ZFSet.pair n η ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hη⟩
      have hζe : ZFSet.pair n ζ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx, hζ⟩
      have hp : normElem I.poset.one (ZFSet.pair a u) ∈ (normPoset I.poset).P :=
        mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
      rw [PairTest, PairTest, apply_insert_restrict_self_pp I,
        hmem_y ha hu hζe hξe, hmem_y ha hu hζe hηe]
      exact ⟨(L.row_iff hp hζe hξe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).1,
        (L.row_iff hp hζe hηe).mpr fun G hG _ x hx ↦
          (ZFSet.mem_inter.mp (hm G hG ▸ hx)).2⟩
  refine ⟨X, L, y, hy_mem, I.pushLaw hj hy_mem hlaw, fun a ha u hu e he e' he' ↦ ?_⟩
  rw [PairTest, apply_insert_restrict_self_pp I, hmem_y ha hu he he']

end TopologyByExample.Forcing.CaptureWideModels
