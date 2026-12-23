/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerStep
public import TopologyByExample.Forcing.Layer016

/-!
# Regular-open completions and projections from complete embeddings

We construct the regular-open forcing poset `roPoset P` of any
`P : ForcingPoset M.carrier` (nonempty regular subsets of `P.P` inside
`M.carrier`, ordered by inclusion with top `P.P`), and prove:

1. `roClose_mem_ro`, `roEmbed_dense`: `p ↦ roEmbed P p` embeds `P` densely
   into `roPoset P`, preserving compatibility, `HasCCC`, and generic
   extensions (`ro_ccc`, `ro_generic_iff`).
2. `roProjGraph i`: any `CompleteEmbedding i : Q → P` induces an exact
   forcing projection `HasProjection (roPoset Q) (roPoset P) (roProjGraph i)`.
3. `roEmbedFn i`: the adjoint right-padding embedding
   `(roPoset Q).P → (roPoset P).P`, satisfying:
   - `roProjFn_roEmbedFn`: `roProjFn i (roEmbedFn i A) = A` (exact retraction).
   - `ro_pull_cone`: `roProjFn i B ⊆ A ↔ B ⊆ roEmbedFn i A` (Galois adjunction).
   - `roEmbedFn_comp`: coherent composition along commuting complete embeddings.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel

variable {M : CTM.{u}} {P Q R : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {p q r A B C : ZFSet.{u}}

/-- A subset `A ⊆ P.P` is regular if every condition densely compatible with `A`
already belongs to `A`. -/
def IsRegular (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, (∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a) → p ∈ A

/-- Regular subsets of `P.P` are automatically downward closed. -/
theorem IsRegular.down {a : ZFSet.{u}} (hA : IsRegular P A) (ha : a ∈ A)
    (hp : p ∈ P.P) (hpa : P.Le p a) : p ∈ A :=
  hA p hp fun p' _ hp'p ↦ ⟨a, ha, p', hp'p.mem_left, P.le_refl p' hp'p.mem_left, hp'p.trans hpa⟩

/-- Compatibility in `P` is definable in `M.carrier`. -/
theorem compat_def (P : ForcingPoset M.carrier) : Definable2 M.carrier P.Compat := by
  have hPm := P.P_mem
  have hlm := P.le_mem
  unfold ForcingPoset.Compat
  zfdef [CapturePatterns.le_def P]

/-- Reflexivity of `Compat` on `P.P`. -/
theorem compat_refl (P : ForcingPoset M.carrier) (hp : p ∈ P.P) : P.Compat p p :=
  ⟨p, hp, P.le_refl p hp, P.le_refl p hp⟩

/-- Helper: `ZFSet.pair a (apply f a) ∈ f` for `a ∈ A` when `f : A → B`. -/
private theorem graph_of {A B f a : ZFSet.{u}} (hf : ZFSet.IsFunc A B f) (ha : a ∈ A) :
    ZFSet.pair a (apply f a) ∈ f :=
  pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ ha)

/-- Helper: every nonempty ZFSet has a member. -/
private theorem exists_mem_of_ne_empty {x : ZFSet.{u}} (hne : x ≠ ∅) : ∃ y, y ∈ x := by
  by_contra h
  push Not at h
  exact hne (ZFSet.ext fun y ↦ ⟨fun hy ↦ (h y hy).elim, fun hy ↦ (ZFSet.notMem_empty y hy).elim⟩)

/-- The regular closure of `A` inside `P.P`. -/
def roClose (P : ForcingPoset M.carrier) (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a) P.P

/-- Membership in `roClose`. -/
theorem mem_roClose :
    p ∈ roClose P A ↔ p ∈ P.P ∧ ∀ p' ∈ P.P, P.Le p' p → ∃ a ∈ A, P.Compat p' a :=
  ZFSet.mem_sep

/-- `roClose P A` is a subset of `P.P`. -/
theorem roClose_sub : roClose P A ⊆ P.P :=
  ZFSet.sep_subset

/-- `roClose P A` is in `M.carrier` whenever `A ∈ M.carrier`. -/
theorem roClose_mem (hA : A ∈ M.carrier) : roClose P A ∈ M.carrier := by
  have hPm := P.P_mem
  have hlm := P.le_mem
  exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem

/-- `roClose P A` is always regular. -/
theorem roClose_regular : IsRegular P (roClose P A) := by
  intro p hp h
  refine mem_roClose.mpr ⟨hp, fun p' hp' hp'p ↦ ?_⟩
  obtain ⟨b, hb, ⟨s, hs, hsp', hsb⟩⟩ := h p' hp' hp'p
  obtain ⟨a, ha, hca⟩ := (mem_roClose.mp hb).2 s hs hsb
  obtain ⟨t, ht, hts, hta⟩ := hca
  exact ⟨a, ha, t, ht, hts.trans hsp', hta⟩

/-- `A ∩ P.P ⊆ roClose P A`. -/
theorem mem_roClose_of_mem (hp : p ∈ P.P) (hA : p ∈ A) : p ∈ roClose P A :=
  mem_roClose.mpr ⟨hp, fun p' hp' hp'p ↦ ⟨p, hA, p', hp', P.le_refl p' hp', hp'p⟩⟩

/-- `roClose` is monotone. -/
theorem roClose_mono (h : A ⊆ B) : roClose P A ⊆ roClose P B := fun _ hp ↦
  let ⟨hpP, hr⟩ := mem_roClose.mp hp
  mem_roClose.mpr ⟨hpP, fun p' hp' hle ↦ let ⟨a, ha, hc⟩ := hr p' hp' hle; ⟨a, h ha, hc⟩⟩

/-- `roClose` fixes regular sets. -/
theorem roClose_eq_of_regular (hsub : A ⊆ P.P) (hreg : IsRegular P A) : roClose P A = A :=
  ZFSet.ext fun p ↦ ⟨fun hp ↦ let ⟨hpP, hr⟩ := mem_roClose.mp hp; hreg p hpP hr,
    fun hp ↦ mem_roClose_of_mem (hsub hp) hp⟩

/-- Regularity is a definable property inside `M.carrier`. -/
theorem def_isRegular (P : ForcingPoset M.carrier) : Definable1 M.carrier (IsRegular P) := by
  have hPm := P.P_mem
  have hlm := P.le_mem
  unfold IsRegular
  zfdef [CapturePatterns.le_def P, compat_def P]

/-- The carrier of the regular-open forcing poset `roPoset P`. -/
def roCarrier (P : ForcingPoset M.carrier) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ A ≠ ∅ ∧ IsRegular P A) (powersetIn M.carrier P.P)

/-- Membership in `roCarrier`. -/
theorem mem_roCarrier :
    A ∈ roCarrier P ↔ A ∈ M.carrier ∧ A ⊆ P.P ∧ A ≠ ∅ ∧ IsRegular P A := by
  rw [roCarrier, ZFSet.mem_sep, mem_powersetIn P.P_mem]
  tauto

/-- `roCarrier P` belongs to `M.carrier`. -/
theorem roCarrier_mem (P : ForcingPoset M.carrier) : roCarrier P ∈ M.carrier := by
  have hreg := def_isRegular P
  have hem : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem M.carrier
  exact sep_mem_of_definable (by zfdef [hreg]) (powersetIn_mem P.P_mem)

/-- `P.P` belongs to `roCarrier P`. -/
theorem top_mem_roCarrier (P : ForcingPoset M.carrier) : P.P ∈ roCarrier P :=
  mem_roCarrier.mpr ⟨P.P_mem, fun _ h ↦ h,
    fun h ↦ ZFSet.notMem_empty P.one (h ▸ P.one_mem_P), fun _ hp _ ↦ hp⟩

/-- The regular-open forcing poset of `P`, ordered by inclusion. -/
def roPoset (P : ForcingPoset M.carrier) : ForcingPoset M.carrier where
  P := roCarrier P
  le := ZFSet.pairSep (fun A B ↦ A ⊆ B) (roCarrier P) (roCarrier P)
  one := P.P
  P_mem := roCarrier_mem P
  le_mem := pairSep_mem (by zfdef) (roCarrier_mem P) (roCarrier_mem P)
  one_mem := P.P_mem
  one_mem_P := top_mem_roCarrier P
  le_subset := Filling.pairSep_subset
  le_refl := fun _ hA ↦ Filling.pair_mem_pairSep.mpr ⟨hA, hA, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h₁ h₂ ↦ by
    obtain ⟨hA, -, h1⟩ := Filling.pair_mem_pairSep.mp h₁
    obtain ⟨-, hC, h2⟩ := Filling.pair_mem_pairSep.mp h₂
    exact Filling.pair_mem_pairSep.mpr ⟨hA, hC, fun _ h ↦ h2 (h1 h)⟩
  le_one := fun _ hA ↦ Filling.pair_mem_pairSep.mpr
    ⟨hA, top_mem_roCarrier P, (mem_roCarrier.mp hA).2.1⟩

/-- Ordering in `roPoset P` is inclusion. -/
theorem roPoset_le :
    (roPoset P).Le A B ↔ A ∈ roCarrier P ∧ B ∈ roCarrier P ∧ A ⊆ B :=
  Filling.pair_mem_pairSep

/-- `roClose P A` lies in `roCarrier P` whenever `A ∈ M.carrier` meets `P.P`. -/
theorem roClose_mem_ro (hA : A ∈ M.carrier) (hne : ∃ p ∈ P.P, p ∈ A) :
    roClose P A ∈ roCarrier P := by
  obtain ⟨p, hpP, hpA⟩ := hne
  exact mem_roCarrier.mpr ⟨roClose_mem hA, roClose_sub,
    fun h ↦ ZFSet.notMem_empty p (h ▸ mem_roClose_of_mem hpP hpA), roClose_regular⟩

/-- Principal regular-open cone generated by `p ∈ P.P`. -/
def roCone (P : ForcingPoset M.carrier) (p : ZFSet.{u}) : ZFSet.{u} :=
  roClose P {p}

/-- `roCone P p` lies in `roCarrier P`. -/
theorem roCone_mem_ro (hp : p ∈ P.P) : roCone P p ∈ roCarrier P :=
  roClose_mem_ro (singleton_mem (trans P.P_mem hp)) ⟨p, hp, ZFSet.mem_singleton.mpr rfl⟩

/-- `p` belongs to `roCone P p`. -/
theorem mem_roCone_self (hp : p ∈ P.P) : p ∈ roCone P p :=
  mem_roClose_of_mem hp (ZFSet.mem_singleton.mpr rfl)

/-- If `p ∈ A` and `A ∈ roCarrier P`, then `roCone P p ⊆ A`. -/
theorem roCone_sub_of_mem (hA : A ∈ roCarrier P) (hp : p ∈ A) : roCone P p ⊆ A := by
  obtain ⟨_, hsub, -, hreg⟩ := mem_roCarrier.mp hA
  rw [← roClose_eq_of_regular hsub hreg]
  exact roClose_mono fun _ hx ↦ (ZFSet.mem_singleton.mp hx) ▸ hp

/-- Compatibility in `roPoset P` is nonempty intersection. -/
theorem roPoset_compat_iff (hA : A ∈ roCarrier P) (hB : B ∈ roCarrier P) :
    (roPoset P).Compat A B ↔ ∃ p ∈ P.P, p ∈ A ∧ p ∈ B := by
  constructor
  · rintro ⟨C, hC, hCA, hCB⟩
    obtain ⟨_, hCsub, hCne, -⟩ := mem_roCarrier.mp hC
    obtain ⟨p, hpC⟩ := exists_mem_of_ne_empty hCne
    exact ⟨p, hCsub hpC, (roPoset_le.mp hCA).2.2 hpC, (roPoset_le.mp hCB).2.2 hpC⟩
  · rintro ⟨p, hpP, hpA, hpB⟩
    exact ⟨roCone P p, roCone_mem_ro hpP,
      roPoset_le.mpr ⟨roCone_mem_ro hpP, hA, roCone_sub_of_mem hA hpA⟩,
      roPoset_le.mpr ⟨roCone_mem_ro hpP, hB, roCone_sub_of_mem hB hpB⟩⟩

/-- `roCone` reflects compatibility. -/
theorem roCone_compat_iff (hp : p ∈ P.P) (hq : q ∈ P.P) :
    (roPoset P).Compat (roCone P p) (roCone P q) ↔ P.Compat p q := by
  rw [roPoset_compat_iff (roCone_mem_ro hp) (roCone_mem_ro hq)]
  constructor
  · rintro ⟨r, hr, hrp, hrq⟩
    obtain ⟨a, ha, r₁, hr₁, hr₁r, hr₁a⟩ := (mem_roClose.mp hrp).2 r hr (P.le_refl r hr)
    obtain rfl := ZFSet.mem_singleton.mp ha
    obtain ⟨b, hb, r₂, hr₂, hr₂r₁, hr₂b⟩ :=
      (mem_roClose.mp hrq).2 r₁ hr₁ (hr₁r.trans (P.le_refl r hr))
    obtain rfl := ZFSet.mem_singleton.mp hb
    exact ⟨r₂, hr₂, hr₂r₁.trans hr₁a, hr₂b⟩
  · rintro ⟨r, hr, hrp, hrq⟩
    exact ⟨r, hr,
      (mem_roCarrier.mp (roCone_mem_ro hp)).2.2.2.down (mem_roCone_self hp) hr hrp,
      (mem_roCarrier.mp (roCone_mem_ro hq)).2.2.2.down (mem_roCone_self hq) hr hrq⟩

/-- `roCone P` is monotone. -/
theorem roCone_mono (h : P.Le p q) : roCone P p ⊆ roCone P q :=
  roCone_sub_of_mem (roCone_mem_ro h.mem_right)
    ((mem_roCarrier.mp (roCone_mem_ro h.mem_right)).2.2.2.down
      (mem_roCone_self h.mem_right) h.mem_left h)

/-- `roPoset P` has the countable chain condition whenever `P` does. -/
theorem ro_ccc (hccc : HasCCC M.carrier P) : HasCCC M.carrier (roPoset P) := by
  intro S hSm hanti
  have hS_ro : ∀ A ∈ S, A ∈ roCarrier P := hanti.1
  have hS_inc : ∀ A ∈ S, ∀ B ∈ S, A ≠ B → ¬ (roPoset P).Compat A B := hanti.2
  have hne : ∀ A ∈ S, ∃ p ∈ P.P, p ∈ A := by
    intro A hA
    obtain ⟨_, hsub, hne', -⟩ := mem_roCarrier.mp (hS_ro A hA)
    obtain ⟨p, hpA⟩ := exists_mem_of_ne_empty hne'
    exact ⟨p, hsub hpA, hpA⟩
  have hdef_f : Definable2 M.carrier fun A p ↦ p ∈ A :=
    (Delta0Pred.mem (TransitiveModel.nonempty (M := M.carrier)) 1 0).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hSm P.P_mem hdef_f hne
  have hffun : IsFunction f := isFunction_of_isFunc hff
  have hR_anti : P.IsAntichain (ran f) := by
    refine ⟨fun p hp ↦ ?_, fun p₁ hp₁ p₂ hp₂ hne' hc ↦ ?_⟩
    · obtain ⟨A, hA⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hff.1 hA)).2
    · obtain ⟨A₁, hA₁⟩ := mem_ran.mp hp₁
      obtain ⟨A₂, hA₂⟩ := mem_ran.mp hp₂
      have hA₁S : A₁ ∈ S := (ZFSet.pair_mem_prod.mp (hff.1 hA₁)).1
      have hA₂S : A₂ ∈ S := (ZFSet.pair_mem_prod.mp (hff.1 hA₂)).1
      have hp₁A₁ : p₁ ∈ A₁ := (apply_eq_of_mem hffun hA₁) ▸ hfr A₁ hA₁S
      have hp₂A₂ : p₂ ∈ A₂ := (apply_eq_of_mem hffun hA₂) ▸ hfr A₂ hA₂S
      have hAneq : A₁ ≠ A₂ := by
        intro heq; apply hne'
        rw [← apply_eq_of_mem hffun hA₁, ← apply_eq_of_mem hffun hA₂, heq]
      obtain ⟨r, hr, hr₁, hr₂⟩ := hc
      exact hS_inc A₁ hA₁S A₂ hA₂S hAneq
        ((roPoset_compat_iff (hS_ro A₁ hA₁S) (hS_ro A₂ hA₂S)).mpr
          ⟨r, hr, (mem_roCarrier.mp (hS_ro A₁ hA₁S)).2.2.2.down hp₁A₁ hr hr₁,
            (mem_roCarrier.mp (hS_ro A₂ hA₂S)).2.2.2.down hp₂A₂ hr hr₂⟩)
  have hR_cnt : IsCountableIn M.carrier (ran f) := hccc (ran f) (ran_mem hfm) hR_anti
  have hdef_g : Definable2 M.carrier fun p A ↦ ZFSet.pair A p ∈ f :=
    (Delta0Pred.pair_mem_const (TransitiveModel.trans (M := M.carrier))
      (TransitiveModel.nonempty (M := M.carrier)) hfm 1 0).toDefinable.of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable (ran_mem hfm) hSm hdef_g
    fun p hp ↦ by
      obtain ⟨A, hA⟩ := mem_ran.mp hp
      exact ⟨A, (ZFSet.pair_mem_prod.mp (hff.1 hA)).1, hA⟩
  refine isCountableIn_of_subset hSm (ran_mem hgm) ?_
    (CapturePatterns.values_countable (ran_mem hfm) hR_cnt hgm hgf)
  intro A hA
  have hpR : apply f A ∈ ran f := mem_ran.mpr ⟨A, graph_of hff hA⟩
  let B := apply g (apply f A)
  have hB_pair : ZFSet.pair B (apply f A) ∈ f := hgr (apply f A) hpR
  have hB_S : B ∈ S := (ZFSet.pair_mem_prod.mp (hff.1 hB_pair)).1
  have heq : B = A := by
    by_contra hneq
    have hpA : apply f A ∈ P.P := apply_mem_codomain hff hA
    have hpB : apply f A ∈ B := (apply_eq_of_mem hffun hB_pair) ▸ hfr B hB_S
    exact hS_inc B hB_S A hA hneq
      ((roPoset_compat_iff (hS_ro B hB_S) (hS_ro A hA)).mpr ⟨apply f A, hpA, hpB, hfr A hA⟩)
  have hgp : ZFSet.pair (apply f A) (apply g (apply f A)) ∈ g := graph_of hgf hpR
  rw [show apply g (apply f A) = A from heq] at hgp
  exact mem_ran.mpr ⟨apply f A, hgp⟩

/-- The image of a `P`-filter inside `roPoset P`. -/
def roFilter (P : ForcingPoset M.carrier) (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { A | A ∈ roCarrier P ∧ ∃ p ∈ G, p ∈ A }

/-- The preimage of a `roPoset P`-filter inside `P`. -/
def roPreFilter (P : ForcingPoset M.carrier) (H : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { p | p ∈ P.P ∧ roCone P p ∈ H }

/-- Any `P`-generic filter yields a `roPoset P`-generic filter with identical extension. -/
theorem ro_generic_of (hG : IsGeneric P G) :
    ∃ hH : IsGeneric (roPoset P) (roFilter P G),
      (M.extend (roPoset P) hH).carrier = (M.extend P hG).carrier := by
  have hfilt : IsFilter (roPoset P) (roFilter P G) := by
    refine ⟨fun _ h ↦ h.1, ⟨top_mem_roCarrier P, P.one, hG.one_mem, P.one_mem_P⟩, ?_, ?_⟩
    · intro A B ⟨_, p, hpG, hpA⟩ hB hAB
      exact ⟨hB, p, hpG, (roPoset_le.mp hAB).2.2 hpA⟩
    · intro A B ⟨hA, p, hpG, hpA⟩ ⟨hB, q, hqG, hqB⟩
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      have hrP := hG.subset hrG
      have hrA := (mem_roCarrier.mp hA).2.2.2.down hpA hrP hrp
      have hrB := (mem_roCarrier.mp hB).2.2.2.down hqB hrP hrq
      exact ⟨roCone P r, ⟨roCone_mem_ro hrP, r, hrG, mem_roCone_self hrP⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hrP, hA, roCone_sub_of_mem hA hrA⟩,
        roPoset_le.mpr ⟨roCone_mem_ro hrP, hB, roCone_sub_of_mem hB hrB⟩⟩
  have hH : IsGeneric (roPoset P) (roFilter P G) := by
    refine ⟨hfilt, fun D hDm hDd ↦ ?_⟩
    let D' := ZFSet.sep (fun p ↦ ∃ A ∈ D, A ∈ roCarrier P ∧ p ∈ A) P.P
    have hD'm : D' ∈ M.carrier :=
      have _ := roCarrier_mem P
      sep_mem_of_definable (by zfdef) P.P_mem
    have hD'd : P.IsDense D' := by
      intro p hp
      obtain ⟨A, hAD, hAle⟩ := hDd (roCone P p) (roCone_mem_ro hp)
      obtain ⟨hA, -, hAsub⟩ := roPoset_le.mp hAle
      obtain ⟨_, hsub, hne, -⟩ := mem_roCarrier.mp hA
      obtain ⟨q, hqA⟩ := exists_mem_of_ne_empty hne
      have hqP := hsub hqA
      obtain ⟨a, ha, r, hr, hrq, hra⟩ := (mem_roClose.mp (hAsub hqA)).2 q hqP (P.le_refl q hqP)
      obtain rfl := ZFSet.mem_singleton.mp ha
      have hrA := (mem_roCarrier.mp hA).2.2.2.down hqA hr hrq
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, A, hAD, hA, hrA⟩, hra⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'm hD'd
    obtain ⟨-, A, hAD, hA, hpA⟩ := ZFSet.mem_sep.mp hpD'
    exact ⟨A, ⟨hA, p, hpG, hpA⟩, hAD⟩
  refine ⟨hH, ?_⟩
  have h1 : (M.extend (roPoset P) hH).carrier ⊆ (M.extend P hG).carrier := by
    refine genericExtension_subset_of_mem _ hH.subset
      (subset_genericExtension P hG.one_mem) ?_
    have heq : genericSet (roPoset P) (roFilter P G) =
        ZFSet.sep (fun A ↦ ∃ p ∈ genericSet P G, p ∈ A) (roCarrier P) := by
      ext A
      rw [mem_genericSet hH.subset, ZFSet.mem_sep]
      exact ⟨fun ⟨hA, p, hp, hpA⟩ ↦ ⟨hA, p, (mem_genericSet hG.subset).mpr hp, hpA⟩,
        fun ⟨hA, p, hp, hpA⟩ ↦ ⟨hA, p, (mem_genericSet hG.subset).mp hp, hpA⟩⟩
    rw [heq]
    have hT := TransitiveModel.trans (M := (M.extend P hG).carrier)
    have hN := TransitiveModel.nonempty (M := (M.extend P hG).carrier)
    have hRCm : roCarrier P ∈ (M.extend P hG).carrier :=
      subset_genericExtension P hG.one_mem (roCarrier_mem P)
    have hGm : genericSet P G ∈ (M.extend P hG).carrier :=
      genericSet_mem_genericExtension P hG.toIsFilter
    have hdef : Definable1 (M.extend P hG).carrier fun A ↦
        ∃ p ∈ genericSet P G, p ∈ A :=
      (DefinablePred.bex_const hT hGm (Delta0Pred.mem hN 0 1).toDefinable).of_iff
        fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := (M.extend P hG).carrier) hdef hRCm
  have h2 : (M.extend P hG).carrier ⊆ (M.extend (roPoset P) hH).carrier := by
    refine genericExtension_subset_of_mem _ hG.subset
      (subset_genericExtension (roPoset P) hH.one_mem) ?_
    have hcone_iff {p : ZFSet.{u}} (hp : p ∈ P.P) :
        p ∈ G ↔ roCone P p ∈ roFilter P G := by
      constructor
      · intro hpG
        exact ⟨roCone_mem_ro hp, p, hpG, mem_roCone_self hp⟩
      · rintro ⟨-, q, hqG, hqC⟩
        let D := ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P
        have hPm := P.P_mem
        have hlm := P.le_mem
        have hpm : p ∈ M.carrier := trans P.P_mem hp
        have hDm : D ∈ M.carrier :=
          sep_mem_of_definable (by zfdef [CapturePatterns.le_def P, compat_def P]) P.P_mem
        have hDd : P.IsDense D := by
          intro r hr
          by_cases hc : P.Compat r p
          · obtain ⟨s, hs, hsr, hsp⟩ := hc
            exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl hsp⟩, hsr⟩
          · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
        obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm hDd
        obtain ⟨-, hcase⟩ := ZFSet.mem_sep.mp hrD
        rcases hcase with hrp | hinc
        · exact hG.upward hrG hp hrp
        · obtain ⟨s, hsG, hsq, hsr⟩ := hG.directed hqG hrG
          obtain ⟨a, ha, t, ht, hts, hta⟩ := (mem_roClose.mp hqC).2 s (hG.subset hsG) hsq
          obtain rfl := ZFSet.mem_singleton.mp ha
          exact (hinc ⟨t, ht, hts.trans hsr, hta⟩).elim
    let cGraph := ZFSet.pairSep (fun p A ↦ A = roCone P p) P.P (roCarrier P)
    have hPm := P.P_mem
    have hlm := P.le_mem
    have hcDef : Definable2 M.carrier fun p A ↦ A = roCone P p := by
      have h : Definable2 M.carrier fun p A ↦ ∀ x ∈ M.carrier,
          x ∈ A ↔ x ∈ P.P ∧ ∀ x' ∈ P.P, P.Le x' x → P.Compat x' p := by
        zfdef [CapturePatterns.le_def P, compat_def P]
      refine h.of_iff fun ρ hρ ↦ ?_
      constructor
      · intro hall
        exact ZFSet.ext fun x ↦ by
          by_cases hxM : x ∈ M.carrier
          · refine (hall x hxM).trans ?_
            unfold roCone; rw [mem_roClose]
            exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
              ⟨fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩,
                fun ⟨a, ha, hc⟩ ↦ (ZFSet.mem_singleton.mp ha) ▸ hc⟩
          · constructor
            · intro hxA; exact (hxM (trans (hρ 1) hxA)).elim
            · intro hxC; exact (hxM (trans P.P_mem (roClose_sub hxC))).elim
      · intro heq x _
        rw [show ρ 1 = roCone P (ρ 0) from heq]
        unfold roCone; rw [mem_roClose]
        exact and_congr_right fun _ ↦ forall₂_congr fun _ _ ↦ imp_congr_right fun _ ↦
          ⟨fun ⟨a, ha, hc⟩ ↦ (ZFSet.mem_singleton.mp ha) ▸ hc,
            fun hc ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, hc⟩⟩
    have hcgm : cGraph ∈ M.carrier := pairSep_mem hcDef P.P_mem (roCarrier_mem P)
    have heq : genericSet P G =
        ZFSet.sep (fun p ↦ ∃ A ∈ genericSet (roPoset P) (roFilter P G),
          ZFSet.pair p A ∈ cGraph) P.P := by
      ext p
      rw [mem_genericSet hG.subset, ZFSet.mem_sep]
      constructor
      · intro hpG
        have hpP := hG.subset hpG
        exact ⟨hpP, roCone P p, (mem_genericSet hH.subset).mpr ((hcone_iff hpP).mp hpG),
          Filling.pair_mem_pairSep.mpr ⟨hpP, roCone_mem_ro hpP, rfl⟩⟩
      · rintro ⟨hpP, A, hAH, hpair⟩
        obtain ⟨-, -, rfl⟩ := Filling.pair_mem_pairSep.mp hpair
        exact (hcone_iff hpP).mpr ((mem_genericSet hH.subset).mp hAH)
    rw [heq]
    have hT := TransitiveModel.trans (M := (M.extend (roPoset P) hH).carrier)
    have hN := TransitiveModel.nonempty (M := (M.extend (roPoset P) hH).carrier)
    have hPm' : P.P ∈ (M.extend (roPoset P) hH).carrier :=
      subset_genericExtension (roPoset P) hH.one_mem P.P_mem
    have hHm : genericSet (roPoset P) (roFilter P G) ∈ (M.extend (roPoset P) hH).carrier :=
      genericSet_mem_genericExtension (roPoset P) hH.toIsFilter
    have hcgm' : cGraph ∈ (M.extend (roPoset P) hH).carrier :=
      subset_genericExtension (roPoset P) hH.one_mem hcgm
    have hdef : Definable1 (M.extend (roPoset P) hH).carrier fun p ↦
        ∃ A ∈ genericSet (roPoset P) (roFilter P G), ZFSet.pair p A ∈ cGraph :=
      (DefinablePred.bex_const hT hHm
        (Delta0Pred.pair_mem_const hT hN hcgm' 1 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (M := (M.extend (roPoset P) hH).carrier) hdef hPm'
  exact Set.Subset.antisymm h1 h2

/-- Pullback of a regular set along a complete embedding `i : Q → P`. -/
def roProjFn (i : CompleteEmbedding Q P) (B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q ↦ ∀ q' ∈ Q.P, Q.Le q' q → ∃ b ∈ B, P.Compat (apply i.fn q') b) Q.P

/-- Membership in `roProjFn`. -/
theorem mem_roProjFn (i : CompleteEmbedding Q P) :
    q ∈ roProjFn i B ↔
      q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q → ∃ b ∈ B, P.Compat (apply i.fn q') b :=
  ZFSet.mem_sep

/-- `roProjFn i B` lies in `roCarrier Q` for every `B ∈ roCarrier P`. -/
theorem roProjFn_mem_ro (i : CompleteEmbedding Q P) (hB : B ∈ roCarrier P) :
    roProjFn i B ∈ roCarrier Q := by
  obtain ⟨hBm, hBsub, hBne, hBreg⟩ := mem_roCarrier.mp hB
  have him := i.fn_mem
  have hPm := P.P_mem
  have hPlm := P.le_mem
  have hQm := Q.P_mem
  have hQlm := Q.le_mem
  have hmem : roProjFn i B ∈ M.carrier := by
    have hdef : Definable1 M.carrier fun q ↦
        ∀ q' ∈ Q.P, Q.Le q' q → ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b := by
      zfdef [CapturePatterns.le_def Q, compat_def P]
    have heq : roProjFn i B = ZFSet.sep (fun q ↦
        ∀ q' ∈ Q.P, Q.Le q' q →
          ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b) Q.P := by
      ext q
      rw [mem_roProjFn, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ ?_
      exact ⟨fun hc ↦ ⟨apply i.fn q', i.apply_mem_P hq', graph_of i.isFunc hq', hc⟩,
        fun ⟨c, _, hqc, hc⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hc⟩
    rw [heq]
    exact sep_mem_of_definable hdef Q.P_mem
  have hreg : IsRegular Q (roProjFn i B) := by
    intro q hq h
    refine (mem_roProjFn i).mpr ⟨hq, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨a, ha, s, hs, hsq', hsa⟩ := h q' hq' hq'q
    obtain ⟨b, hb, hc⟩ := ((mem_roProjFn i).mp ha).2 s hs hsa
    obtain ⟨r, hr, hrs, hrb⟩ := hc
    exact ⟨b, hb, r, hr, hrs.trans (i.mono s hs q' hq' hsq'), hrb⟩
  have hne : roProjFn i B ≠ ∅ := by
    obtain ⟨p, hpB⟩ := exists_mem_of_ne_empty hBne
    obtain ⟨q, hqQ, hred⟩ := i.reduction p (hBsub hpB)
    have hq_mem : q ∈ roProjFn i B :=
      (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ⟨p, hpB, hred q' hq' hq'q⟩⟩
    exact fun h ↦ ZFSet.notMem_empty q (h ▸ hq_mem)
  exact mem_roCarrier.mpr ⟨hmem, ZFSet.sep_subset, hne, hreg⟩

/-- Internal function graph of the regular-open projection `roPoset P → roPoset Q`. -/
def roProjGraph (i : CompleteEmbedding Q P) : ZFSet.{u} :=
  ZFSet.pairSep (fun B A ↦ A = roProjFn i B) (roCarrier P) (roCarrier Q)

/-- Every complete embedding `i : Q → P` induces an exact forcing projection
from `roPoset P` onto `roPoset Q`. -/
theorem hasProjection_roProj (i : CompleteEmbedding Q P) :
    HasProjection (roPoset Q) (roPoset P) (roProjGraph i) := by
  have him := i.fn_mem
  have hPm := P.P_mem
  have hPlm := P.le_mem
  have hQm := Q.P_mem
  have hQlm := Q.le_mem
  have hdef : Definable2 M.carrier fun B A ↦ A = roProjFn i B := by
    have h : Definable2 M.carrier fun B A ↦ ∀ q ∈ M.carrier,
        q ∈ A ↔ q ∈ Q.P ∧ ∀ q' ∈ Q.P, Q.Le q' q →
          ∃ b ∈ B, ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b := by
      zfdef [CapturePatterns.le_def Q, compat_def P]
    refine h.of_iff fun ρ hρ ↦ ?_
    have hiff {q' b : ZFSet.{u}} (hq' : q' ∈ Q.P) :
        P.Compat (apply i.fn q') b ↔ ∃ c ∈ P.P, ZFSet.pair q' c ∈ i.fn ∧ P.Compat c b :=
      ⟨fun hc ↦ ⟨apply i.fn q', i.apply_mem_P hq', graph_of i.isFunc hq', hc⟩,
        fun ⟨c, _, hqc, hc⟩ ↦ (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hqc).symm ▸ hc⟩
    constructor
    · intro hall
      exact ZFSet.ext fun q ↦ by
        by_cases hqM : q ∈ M.carrier
        · refine (hall q hqM).trans ?_
          rw [mem_roProjFn]
          exact and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
            exists_congr fun b ↦ and_congr_right fun _ ↦ (hiff hq').symm
        · constructor
          · intro hqA; exact (hqM (trans (hρ 1) hqA)).elim
          · intro hqR; exact (hqM (trans Q.P_mem ((mem_roProjFn i).mp hqR).1)).elim
    · intro heq q _
      rw [show ρ 1 = roProjFn i (ρ 0) from heq, mem_roProjFn]
      exact and_congr_right fun _ ↦ forall₂_congr fun q' hq' ↦ imp_congr_right fun _ ↦
        exists_congr fun b ↦ and_congr_right fun _ ↦ hiff hq'
  have hmem : roProjGraph i ∈ M.carrier :=
    pairSep_mem hdef (roCarrier_mem P) (roCarrier_mem Q)
  have hfunc : ZFSet.IsFunc (roCarrier P) (roCarrier Q) (roProjGraph i) := by
    refine ⟨Filling.pairSep_subset, fun B hB ↦ ?_⟩
    exact ⟨roProjFn i B, Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩,
      fun _ hA ↦ (Filling.pair_mem_pairSep.mp hA).2.2⟩
  have happ {B : ZFSet.{u}} (hB : B ∈ roCarrier P) : apply (roProjGraph i) B = roProjFn i B :=
    apply_eq_of_mem (isFunction_of_isFunc hfunc)
      (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro i hB, rfl⟩)
  refine ⟨hmem, hfunc, ?_, ?_, ?_, ?_⟩
  · change apply (roProjGraph i) P.P = Q.P
    rw [happ (top_mem_roCarrier P)]
    exact ZFSet.ext fun q ↦ by
      rw [mem_roProjFn]
      exact ⟨And.left, fun hq ↦ ⟨hq, fun q' hq' _ ↦
        ⟨apply i.fn q', i.apply_mem_P hq', compat_refl P (i.apply_mem_P hq')⟩⟩⟩
  · intro B₁ hB₁ B₂ hB₂ hle
    rw [happ hB₁, happ hB₂]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i hB₁, roProjFn_mem_ro i hB₂, fun q hq ↦ ?_⟩
    obtain ⟨hqQ, hr⟩ := (mem_roProjFn i).mp hq
    refine (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ?_⟩
    obtain ⟨b, hb, hc⟩ := hr q' hq' hq'q
    exact ⟨b, (roPoset_le.mp hle).2.2 hb, hc⟩
  · intro A hA
    let B := roClose P (ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P)
    have hAm := (mem_roCarrier.mp hA).1
    have hAsub := (mem_roCarrier.mp hA).2.1
    have hAne := (mem_roCarrier.mp hA).2.2.1
    have hAreg := (mem_roCarrier.mp hA).2.2.2
    have hSm : ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P ∈ M.carrier :=
      sep_mem_of_definable (by zfdef) P.P_mem
    obtain ⟨a₀, ha₀A⟩ := exists_mem_of_ne_empty hAne
    have hB : B ∈ roCarrier P := roClose_mem_ro hSm
      ⟨apply i.fn a₀, i.apply_mem_P (hAsub ha₀A),
        ZFSet.mem_sep.mpr ⟨i.apply_mem_P (hAsub ha₀A), a₀, ha₀A, graph_of i.isFunc (hAsub ha₀A)⟩⟩
    refine ⟨B, hB, ?_⟩
    rw [happ hB]
    ext q
    rw [mem_roProjFn]
    constructor
    · rintro ⟨hqQ, hr⟩
      refine hAreg q hqQ fun q' hq' hq'q ↦ ?_
      obtain ⟨b, hbB, s, hs, hsq', hsb⟩ := hr q' hq' hq'q
      obtain ⟨p, hpS, t, ht, hts, htp⟩ := (mem_roClose.mp hbB).2 s hs hsb
      obtain ⟨-, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpS
      have hpeq : p = apply i.fn a := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpa).symm
      have hcp : P.Compat (apply i.fn q') (apply i.fn a) :=
        ⟨t, ht, hts.trans hsq', hpeq ▸ htp⟩
      refine ⟨a, haA, ?_⟩
      by_contra hinc
      exact i.incompat q' hq' a (hAsub haA) hinc hcp
    · intro hqA
      refine ⟨hAsub hqA, fun q' hq' hq'q ↦ ?_⟩
      have hq'A := hAreg.down hqA hq' hq'q
      refine ⟨apply i.fn q',
        mem_roClose_of_mem (i.apply_mem_P hq')
          (ZFSet.mem_sep.mpr ⟨i.apply_mem_P hq', q', hq'A, graph_of i.isFunc hq'⟩),
        compat_refl P (i.apply_mem_P hq')⟩
  · intro B hB A hA hle
    rw [happ hB] at hle
    have hAsub := (roPoset_le.mp hle).2.2
    have hAne := (mem_roCarrier.mp hA).2.2.1
    obtain ⟨q, hqA⟩ := exists_mem_of_ne_empty hAne
    have hqQ := (mem_roCarrier.mp hA).2.1 hqA
    obtain ⟨b, hbB, p₀, hp₀, hp₀q, hp₀b⟩ :=
      ((mem_roProjFn i).mp (hAsub hqA)).2 q hqQ (Q.le_refl q hqQ)
    have hp₀B := (mem_roCarrier.mp hB).2.2.2.down hbB hp₀ hp₀b
    have hC := roCone_mem_ro hp₀
    refine ⟨roCone P p₀, hC, roPoset_le.mpr ⟨hC, hB, roCone_sub_of_mem hB hp₀B⟩, ?_⟩
    rw [happ hC]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i hC, hA, fun q' hq' ↦ ?_⟩
    obtain ⟨hq'Q, hr⟩ := (mem_roProjFn i).mp hq'
    refine (mem_roCarrier.mp hA).2.2.2 q' hq'Q fun q'' hq'' hq''q' ↦ ?_
    obtain ⟨c, hc, s, hs, hsq'', hsc⟩ := hr q'' hq'' hq''q'
    obtain ⟨d, hd, t, ht, hts, htd⟩ := (mem_roClose.mp hc).2 s hs hsc
    obtain rfl := ZFSet.mem_singleton.mp hd
    have hcp : P.Compat (apply i.fn q'') (apply i.fn q) :=
      ⟨t, ht, hts.trans hsq'', htd.trans hp₀q⟩
    refine ⟨q, hqA, ?_⟩
    by_contra hinc
    exact i.incompat q'' hq'' q hqQ hinc hcp

/-- The adjoint right-padding embedding `(roPoset Q).P → (roPoset P).P` induced
by a complete embedding `i : Q → P`. -/
def roEmbedFn (i : CompleteEmbedding Q P) (A : ZFSet.{u}) : ZFSet.{u} :=
  roClose P (ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P)

/-- `roEmbedFn i A` lies in `roCarrier P`. -/
theorem roEmbedFn_mem_ro (i : CompleteEmbedding Q P) (hA : A ∈ roCarrier Q) :
    roEmbedFn i A ∈ roCarrier P := by
  have him := i.fn_mem
  have hAm := (mem_roCarrier.mp hA).1
  have hAsub := (mem_roCarrier.mp hA).2.1
  have hAne := (mem_roCarrier.mp hA).2.2.1
  have hSm : ZFSet.sep (fun p ↦ ∃ a ∈ A, ZFSet.pair a p ∈ i.fn) P.P ∈ M.carrier :=
    sep_mem_of_definable (by zfdef) P.P_mem
  obtain ⟨a₀, ha₀A⟩ := exists_mem_of_ne_empty hAne
  exact roClose_mem_ro hSm
    ⟨apply i.fn a₀, i.apply_mem_P (hAsub ha₀A),
      ZFSet.mem_sep.mpr ⟨i.apply_mem_P (hAsub ha₀A), a₀, ha₀A, graph_of i.isFunc (hAsub ha₀A)⟩⟩

/-- Exact retraction: `roProjFn i (roEmbedFn i A) = A`. -/
theorem roProjFn_roEmbedFn (i : CompleteEmbedding Q P) (hA : A ∈ roCarrier Q) :
    roProjFn i (roEmbedFn i A) = A := by
  have hAsub := (mem_roCarrier.mp hA).2.1
  have hAreg := (mem_roCarrier.mp hA).2.2.2
  ext q
  rw [mem_roProjFn]
  constructor
  · rintro ⟨hqQ, hr⟩
    refine hAreg q hqQ fun q' hq' hq'q ↦ ?_
    obtain ⟨b, hbB, s, hs, hsq', hsb⟩ := hr q' hq' hq'q
    obtain ⟨p, hpS, t, ht, hts, htp⟩ := (mem_roClose.mp hbB).2 s hs hsb
    obtain ⟨-, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpS
    have hpeq : p = apply i.fn a := (apply_eq_of_mem (isFunction_of_isFunc i.isFunc) hpa).symm
    refine ⟨a, haA, ?_⟩
    by_contra hinc
    exact i.incompat q' hq' a (hAsub haA) hinc ⟨t, ht, hts.trans hsq', hpeq ▸ htp⟩
  · intro hqA
    refine ⟨hAsub hqA, fun q' hq' hq'q ↦ ?_⟩
    have hq'A := hAreg.down hqA hq' hq'q
    exact ⟨apply i.fn q',
      mem_roClose_of_mem (i.apply_mem_P hq')
        (ZFSet.mem_sep.mpr ⟨i.apply_mem_P hq', q', hq'A, graph_of i.isFunc hq'⟩),
      compat_refl P (i.apply_mem_P hq')⟩

/-- Exact Galois adjunction: `roProjFn i B ⊆ A ↔ B ⊆ roEmbedFn i A`. -/
theorem ro_pull_cone_iff (i : CompleteEmbedding Q P)
    (hB : B ∈ roCarrier P) (hA : A ∈ roCarrier Q) :
    roProjFn i B ⊆ A ↔ B ⊆ roEmbedFn i A := by
  constructor
  · intro hsub p hpB
    have hBsub := (mem_roCarrier.mp hB).2.1
    have hBreg := (mem_roCarrier.mp hB).2.2.2
    refine mem_roClose.mpr ⟨hBsub hpB, fun p' hp' hp'p ↦ ?_⟩
    have hp'B := hBreg.down hpB hp' hp'p
    obtain ⟨q, hqQ, hred⟩ := i.reduction p' hp'
    have hqP : q ∈ roProjFn i B :=
      (mem_roProjFn i).mpr ⟨hqQ, fun q' hq' hq'q ↦ ⟨p', hp'B, hred q' hq' hq'q⟩⟩
    exact ⟨apply i.fn q, ZFSet.mem_sep.mpr ⟨i.apply_mem_P hqQ, q, hsub hqP, graph_of i.isFunc hqQ⟩,
      (hred q hqQ (Q.le_refl q hqQ)).symm⟩
  · intro hsub q hq
    have hq' := (mem_roProjFn i).mp hq
    rw [← roProjFn_roEmbedFn i hA]
    refine (mem_roProjFn i).mpr ⟨hq'.1, fun q' hq'Q hq'q ↦ ?_⟩
    obtain ⟨b, hbB, hc⟩ := hq'.2 q' hq'Q hq'q
    exact ⟨b, hsub hbB, hc⟩

/-- Coherent composition of `roEmbedFn` along commuting complete embeddings. -/
theorem roEmbedFn_comp {i₁ : CompleteEmbedding P Q} {i₂ : CompleteEmbedding Q R}
    {i₁₂ : CompleteEmbedding P R}
    (hcomp : ∀ p ∈ P.P, apply i₁₂.fn p = apply i₂.fn (apply i₁.fn p))
    (hA : A ∈ roCarrier P) :
    roEmbedFn i₁₂ A = roEmbedFn i₂ (roEmbedFn i₁ A) := by
  have h1 := roEmbedFn_mem_ro i₁ hA
  have h12 := roEmbedFn_mem_ro i₁₂ hA
  have hAsub := (mem_roCarrier.mp hA).2.1
  refine ZFSet.ext fun r ↦ ⟨fun hr ↦ ?_, fun hr ↦ ?_⟩
  · refine roClose_mono (fun x hx ↦ ?_) hr
    obtain ⟨hxR, a, haA, hxa⟩ := ZFSet.mem_sep.mp hx
    have hxeq : x = apply i₂.fn (apply i₁.fn a) :=
      (apply_eq_of_mem (isFunction_of_isFunc i₁₂.isFunc) hxa).symm.trans (hcomp a (hAsub haA))
    exact ZFSet.mem_sep.mpr ⟨hxR, apply i₁.fn a,
      mem_roClose_of_mem (i₁.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁.apply_mem_P (hAsub haA), a, haA, graph_of i₁.isFunc (hAsub haA)⟩),
      hxeq ▸ graph_of i₂.isFunc (i₁.apply_mem_P (hAsub haA))⟩
  · refine (mem_roCarrier.mp h12).2.2.2 r (roClose_sub hr) fun r' hr' hr'r ↦ ?_
    obtain ⟨b, hbS, s, hs, hsr', hsb⟩ := (mem_roClose.mp hr).2 r' hr' hr'r
    obtain ⟨-, q, hqE, hbq⟩ := ZFSet.mem_sep.mp hbS
    have hbeq : b = apply i₂.fn q := (apply_eq_of_mem (isFunction_of_isFunc i₂.isFunc) hbq).symm
    obtain ⟨s₀, hs₀, hred⟩ := i₂.reduction s hs
    have hcs₀q : Q.Compat s₀ q := by
      by_contra hinc
      obtain ⟨u, hu, hus₀, hus⟩ := hred s₀ hs₀ (Q.le_refl s₀ hs₀)
      exact i₂.incompat s₀ hs₀ q (roClose_sub hqE) hinc
        ⟨u, hu, hus₀, hus.trans (hbeq ▸ hsb)⟩
    obtain ⟨s', hs', hs's₀, hs'q⟩ := hcs₀q
    obtain ⟨c, hcS, t, ht, hts', htc⟩ := (mem_roClose.mp hqE).2 s' hs' hs'q
    obtain ⟨-, a, haA, hca⟩ := ZFSet.mem_sep.mp hcS
    have hceq : c = apply i₁.fn a := (apply_eq_of_mem (isFunction_of_isFunc i₁.isFunc) hca).symm
    obtain ⟨u, hu, hut, hus⟩ := hred t ht (hts'.trans hs's₀)
    have hle_a : R.Le u (apply i₁₂.fn a) := by
      rw [hcomp a (hAsub haA)]
      exact hut.trans (i₂.mono t ht (apply i₁.fn a) (i₁.apply_mem_P (hAsub haA)) (hceq ▸ htc))
    exact ⟨apply i₁₂.fn a,
      mem_roClose_of_mem (i₁₂.apply_mem_P (hAsub haA))
        (ZFSet.mem_sep.mpr ⟨i₁₂.apply_mem_P (hAsub haA), a, haA,
          graph_of i₁₂.isFunc (hAsub haA)⟩),
      u, hu, hus.trans hsr', hle_a⟩

end TopologyByExample.Forcing.CaptureTheta
