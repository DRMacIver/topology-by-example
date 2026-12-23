/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Decode

/-!
# First-order evaluation and existence of deterministic Borel codes

We give a strictly first-order characterization `IsCodeEval V X l C E α r`
of well-founded valuation functions `E` on deterministic countable Borel
codes `C ⊆ codeBase l` (witnessed by an ordinal rank `r : dom E → α`),
and define `HasEval V X l C A`. We prove:

1. `IsCodeEval.unique` / `HasEval.unique`: on a deterministic code `C`,
   at most one set `A` satisfies `HasEval V X l C A`.
2. `IsCodeEval.borel` / `HasEval.borel`: every evaluated set belongs to
   `borel V X l`.
3. `def_hasEval`: `HasEval V X l C A` is first-order definable in `V`.
4. `exists_code_of_borel`: every `A ∈ borel V X l` is evaluated by some
   deterministic code `C ⊆ codeBase l` in `V` (via `borel_le`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X l C E E₁ E₂ α α₁ α₂ r r₁ r₂ s A A₁ A₂ i j k k₁ k₂ s₁ s₂ : ZFSet.{u}}

/-- Helper: extensionality bounded to `V`. -/
private theorem ext_in_V {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ V) :
    a = b ↔ ∀ t ∈ V, t ∈ a ↔ t ∈ b :=
  ⟨fun h _ _ ↦ by rw [h], fun h ↦ ZFSet.ext fun t ↦
    ⟨fun ht ↦ (h t (TransitiveModel.trans ha ht)).mp ht,
     fun ht ↦ (h t (TransitiveModel.trans hb ht)).mpr ht⟩⟩

/-- Helper: left coordinate of a pair belonging to `V` belongs to `V`. -/
private theorem fst_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : a ∈ V := by
  have h1 : ({a} : ZFSet.{u}) ∈ V :=
    TransitiveModel.trans h (by unfold ZFSet.pair; exact ZFSet.mem_insert _ _)
  exact TransitiveModel.trans h1 (ZFSet.mem_singleton.mpr rfl)

/-- Helper: right coordinate of a pair belonging to `V` belongs to `V`. -/
private theorem snd_mem_of_pair_mem {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ V) : b ∈ V := by
  have h1 : ({a, b} : ZFSet.{u}) ∈ V := TransitiveModel.trans h (by
    unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  exact TransitiveModel.trans h1 (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))

/-- `IsFunction` is first-order definable in `V`. -/
private theorem definable1_isFunction : Definable1 V IsFunction :=
  (by zfdef : Definable1 V fun f ↦
    (∀ z ∈ f, ∃ a ∈ V, ∃ b ∈ V, z = ZFSet.pair a b) ∧
    ∀ a ∈ V, ∀ b₁ ∈ V, ∀ b₂ ∈ V,
      ZFSet.pair a b₁ ∈ f → ZFSet.pair a b₂ ∈ f → b₁ = b₂).of_iff fun _ hρ ↦ by
    unfold IsFunction
    refine and_congr ?_ ?_
    · refine forall₂_congr fun z hz ↦ ?_
      exact ⟨fun ⟨a, _, b, _, he⟩ ↦ ⟨a, b, he⟩, fun ⟨a, b, he⟩ ↦ by
        have hp : ZFSet.pair a b ∈ V := he ▸ TransitiveModel.trans (hρ 0) hz
        exact ⟨a, fst_mem_of_pair_mem hp, b, snd_mem_of_pair_mem hp, he⟩⟩
    · exact ⟨fun h a b₁ b₂ h1 h2 ↦
        h a (fst_mem_of_pair_mem (TransitiveModel.trans (hρ 0) h1))
          b₁ (snd_mem_of_pair_mem (TransitiveModel.trans (hρ 0) h1))
          b₂ (snd_mem_of_pair_mem (TransitiveModel.trans (hρ 0) h2)) h1 h2,
        fun h a _ b₁ _ b₂ _ h1 h2 ↦ h a b₁ b₂ h1 h2⟩

/-- `snocSeq` is internal to `V`. -/
theorem snocSeq_mem (hs : s ∈ V) (hk : k ∈ V) : snocSeq s k ∈ V :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

/-- `ZFSet.IsOrdinal` is first-order definable in `V`. -/
theorem definable1_isOrdinal : Definable1 V ZFSet.IsOrdinal :=
  (by zfdef : Definable1 V fun a ↦
    (∀ x ∈ a, ∀ y ∈ x, y ∈ a) ∧
      ∀ x ∈ a, ∀ y ∈ x, ∀ z ∈ y, z ∈ x).of_iff fun _ _ ↦ by
    rw [ZFSet.isOrdinal_iff_forall_mem_isTransitive]
    rfl

/-- Cylinder set corresponding to `(i, j, k)` on `tuples V X l`. -/
def cylSet (V : Set ZFSet.{u}) [TransitiveModel V] (X l i j k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ apply (apply t i) j = k) (tuples V X l)

/-- Every `cylSet` for `i ∈ l`, `j, k ∈ ω` belongs to `cylinders V X l`. -/
theorem cylSet_mem_cylinders (hx : X ∈ V) (hl : l ∈ V)
    (hi : i ∈ l) (hj : j ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
    cylSet V X l i j k ∈ cylinders V X l := by
  have him : i ∈ V := trans hl hi
  have hjm : j ∈ V := trans omega_mem hj
  have hkm : k ∈ V := trans omega_mem hk
  exact (mem_cylinders hx hl).mpr
    ⟨sep_mem_of_definable (by zfdef [def_app, app_mem]) (tuples_mem _ hx _ hl),
      ZFSet.sep_subset, i, hi, j, hj, k, hk,
      fun _ ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩

/-- `cylSet` is first-order definable (as a relation on `Y, X, l, i, j, k`). -/
theorem cylSet_mem_V (hx : X ∈ V) (hl : l ∈ V) (hi : i ∈ V) (hj : j ∈ V) (hk : k ∈ V) :
    cylSet V X l i j k ∈ V :=
  sep_mem_of_definable (by zfdef [def_app, app_mem]) (tuples_mem _ hx _ hl)

/-- `snocSeq` is first-order definable in `V`. -/
theorem def_snocSeq : Definable3 V fun y s k ↦ y = snocSeq s k := by
  have h : Definable3 V fun y s k ↦
      ∃ d ∈ V, (∀ i ∈ V, i ∈ d ↔ ∃ w ∈ V, ZFSet.pair i w ∈ s) ∧
      ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair d k ∨ z ∈ s := by
    zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨d, hdm, hdd, hmem⟩
    have hd : d = dom (ρ 1) := by
      ext x
      constructor
      · intro hx
        exact mem_dom.mpr (let ⟨w, _, hw⟩ := (hdd x (trans hdm hx)).mp hx; ⟨w, hw⟩)
      · intro hx
        obtain ⟨w, hw⟩ := mem_dom.mp hx
        have hpm : ZFSet.pair x w ∈ V := trans (hρ 1) hw
        exact (hdd x (fst_mem_of_pair_mem hpm)).mpr ⟨w, snd_mem_of_pair_mem hpm, hw⟩
    subst hd
    ext z
    constructor
    · intro hz
      exact ((hmem z (trans (hρ 0) hz)).mp hz).elim
        (fun e ↦ e ▸ ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _)
    · intro hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzs
      · exact (hmem _ (pair_mem (dom_mem (hρ 1)) (hρ 2))).mpr (.inl rfl)
      · exact (hmem z (trans (hρ 1) hzs)).mpr (.inr hzs)
  · intro heq
    change ρ 0 = snocSeq (ρ 1) (ρ 2) at heq
    rw [heq]
    refine ⟨dom (ρ 1), dom_mem (hρ 1), fun x _ ↦ ?_, fun z _ ↦ ?_⟩
    · exact mem_dom.trans
        ⟨fun ⟨w, hw⟩ ↦ ⟨w, snd_mem_of_pair_mem (trans (hρ 1) hw), hw⟩,
        fun ⟨w, _, hw⟩ ↦ ⟨w, hw⟩⟩
    · exact ZFSet.mem_insert_iff

/-- Well-founded evaluation `E` of a Borel code `C` on `tuples V X l`,
witnessed by a rank function `r : dom E → α` into an ordinal `α`. -/
structure IsCodeEval (V : Set ZFSet.{u}) [TransitiveModel V]
    (X l C E α r : ZFSet.{u}) : Prop where
  /-- The rank bound `α` is an ordinal. -/
  ord : α.IsOrdinal
  /-- `E` is a function mapping code nodes to Borel subsets. -/
  eFun : IsFunction E
  /-- `r` is a function assigning ordinal ranks to nodes in `dom E`. -/
  rFun : IsFunction r
  /-- `r` has the same domain as `E`. -/
  dom_eq : dom r = dom E
  /-- Every node's rank lies in `α`. -/
  rank_mem : ∀ s ∈ dom E, apply r s ∈ α
  /-- Every node in `dom E` satisfies its local cylinder, complement, or union equation. -/
  node : ∀ s ∈ dom E,
    (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
      apply E s = cylSet V X l i j k) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧
      snocSeq s (zfNat 0) ∈ dom E ∧
      apply r (snocSeq s (zfNat 0)) ∈ apply r s ∧
      apply E s = CaptureTraces.neg (tuples V X l) (apply E (snocSeq s (zfNat 0)))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ k ∈ ZFSet.omega.{u},
        snocSeq s k ∈ dom E ∧ apply r (snocSeq s k) ∈ apply r s) ∧
      apply E s = ZFSet.sep
        (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k))
        (tuples V X l))

/-- First-order predicate: `C` is a deterministic subset of `codeBase l` with a
well-founded evaluation giving `A` at the root `∅`. -/
def HasEval (V : Set ZFSet.{u}) [TransitiveModel V]
    (X l C A : ZFSet.{u}) : Prop :=
  C ⊆ codeBase l ∧ IsDetCode C ∧
    ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      IsCodeEval V X l C E α r ∧ ∅ ∈ dom E ∧ apply E ∅ = A

private theorem tag_ne01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem tag_ne02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hmem

private theorem tag_ne12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hmem : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 := h ▸ by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hmem
  have : zfNat.{u} 2 ∈ (∅ : ZFSet.{u}) := heq ▸ ZFSet.mem_singleton.mpr rfl
  exact ZFSet.notMem_empty _ this

/-- Two well-founded evaluations of a deterministic code agree on all common nodes. -/
theorem IsCodeEval.unique (hdet : IsDetCode C)
    (h₁ : IsCodeEval V X l C E₁ α₁ r₁) (h₂ : IsCodeEval V X l C E₂ α₂ r₂) :
    ∀ s ∈ dom E₁, s ∈ dom E₂ → apply E₁ s = apply E₂ s := by
  have hmain : ∀ β, ∀ s ∈ dom E₁, apply r₁ s = β → s ∈ dom E₂ →
      apply E₁ s = apply E₂ s := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs₁ hβ hs₂
      rcases h₁.node s hs₁ with ⟨i, _, j, _, k, _, hc₁, he₁⟩ |
        ⟨hc₁, hch₁, hr₁, he₁⟩ | ⟨hc₁, hch₁, he₁⟩ <;>
      rcases h₂.node s hs₂ with ⟨i', _, j', _, k', _, hc₂, he₂⟩ |
        ⟨hc₂, hch₂, _, he₂⟩ | ⟨hc₂, hch₂, he₂⟩
      · have hl := hdet s _ _ hc₁ hc₂
        obtain ⟨-, hq⟩ := ZFSet.pair_inj.mp hl
        obtain ⟨rfl, hq'⟩ := ZFSet.pair_inj.mp hq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'
        rw [he₁, he₂]
      · exact (tag_ne02 (hdet s _ _ hc₂ hc₁)).elim
      · exact (tag_ne12 (hdet s _ _ hc₂ hc₁)).elim
      · exact (tag_ne02 (hdet s _ _ hc₁ hc₂)).elim
      · rw [he₁, he₂, ih _ (hβ ▸ hr₁) _ hch₁ rfl hch₂]
      · exact (tag_ne01 (hdet s _ _ hc₁ hc₂)).elim
      · exact (tag_ne12 (hdet s _ _ hc₁ hc₂)).elim
      · exact (tag_ne01 (hdet s _ _ hc₂ hc₁)).elim
      · rw [he₁, he₂]
        ext t
        simp only [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
        rw [ih _ (hβ ▸ (hch₁ k hk).2) _ (hch₁ k hk).1 rfl (hch₂ k hk).1]
  exact fun s hs₁ hs₂ ↦ hmain (apply r₁ s) s hs₁ rfl hs₂

/-- Every node evaluated by `IsCodeEval` belongs to `borel V X l`. -/
theorem IsCodeEval.borel (hx : X ∈ V) (hl : l ∈ V) (hEm : E ∈ V)
    (h : IsCodeEval V X l C E α r) :
    ∀ s ∈ dom E, apply E s ∈ CaptureTraces.borel V X l := by
  have hT := tuples_mem _ hx _ hl
  have hcl := borel_closed hx hl
  have hmain : ∀ β, ∀ s ∈ dom E, apply r s = β →
      apply E s ∈ CaptureTraces.borel V X l := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro s hs hβ
      rcases h.node s hs with ⟨i, hi, j, hj, k, hk, -, he⟩ |
        ⟨-, hch, hr, he⟩ | ⟨-, hch, he⟩
      · rw [he]
        exact cylinder_borel hx hl (cylSet_mem_cylinders hx hl hi hj hk)
      · rw [he]
        exact hcl.compl _ (ih _ (hβ ▸ hr) _ hch rfl)
      · rw [he]
        have hsm : s ∈ V :=
          fst_mem_of_pair_mem (TransitiveModel.trans hEm (pair_apply_mem h.eFun hs))
        have hsnoc : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V :=
          fun _ ha _ hb ↦ snocSeq_mem ha hb
        let F := ZFSet.sep (fun A ↦ ∃ k ∈ ZFSet.omega.{u}, A = apply E (snocSeq s k))
          (powersetIn V (tuples V X l))
        have hFm : F ∈ V := sep_mem_of_definable (by
          have hwm : ZFSet.omega.{u} ∈ V := omega_mem
          have hEm' : E ∈ V := hEm
          zfdef [def_snocSeq, hsnoc, def_app, app_mem]) (powersetIn_mem hT)
        have hFsub : F ⊆ CaptureTraces.borel V X l := by
          intro A hA
          obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp hA
          exact ih _ (hβ ▸ (hch k hk).2) _ (hch k hk).1 rfl
        have hFc : IsCountableIn V F :=
          SouslinPair.countable_of_relation hFm omega_mem
            (hasInjectionIn_of_subset omega_mem fun _ x ↦ x)
            (R := fun A k ↦ k ∈ ZFSet.omega.{u} ∧ A = apply E (snocSeq s k))
            (by
              have hwm : ZFSet.omega.{u} ∈ V := omega_mem
              have hEm' : E ∈ V := hEm
              zfdef [def_snocSeq, hsnoc, def_app, app_mem])
            (fun A hA ↦ let ⟨_, k, hk, he⟩ := ZFSet.mem_sep.mp hA; ⟨k, hk, hk, he⟩)
            (fun _ _ _ _ _ _ h1 h2 ↦ h1.2.trans h2.2.symm)
        have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k))
            (tuples V X l) = ZFSet.sUnion F := by
          ext t
          simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
          constructor
          · rintro ⟨ht, k, hk, htk⟩
            have hAk : apply E (snocSeq s k) ∈ CaptureTraces.borel V X l :=
              ih _ (hβ ▸ (hch k hk).2) _ (hch k hk).1 rfl
            have hAm : apply E (snocSeq s k) ∈ V := trans (borel_mem _ hx _ hl) hAk
            exact ⟨_, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hT).mpr
              ⟨hAm, borel_sub hx hl hAk⟩, k, hk, rfl⟩, htk⟩
          · rintro ⟨A, hAF, htA⟩
            obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp hAF
            have hAk := ih _ (hβ ▸ (hch k hk).2) _ (hch k hk).1 rfl
            exact ⟨borel_sub hx hl hAk htA, k, hk, htA⟩
        rw [heq]
        exact hcl.join F hFm hFsub hFc
  exact fun s hs ↦ hmain (apply r s) s hs rfl

/-- `HasEval` uniquely determines its value on any deterministic code. -/
theorem HasEval.unique (h₁ : HasEval V X l C A₁) (h₂ : HasEval V X l C A₂) :
    A₁ = A₂ := by
  obtain ⟨-, hdet, E₁, -, α₁, -, r₁, -, he₁, hd₁, rfl⟩ := h₁
  obtain ⟨-, -, E₂, -, α₂, -, r₂, -, he₂, hd₂, rfl⟩ := h₂
  exact he₁.unique hdet he₂ ∅ hd₁ hd₂

/-- Every set evaluated by `HasEval` belongs to `borel V X l`. -/
theorem HasEval.borel (hx : X ∈ V) (hl : l ∈ V) (h : HasEval V X l C A) :
    A ∈ CaptureTraces.borel V X l := by
  obtain ⟨-, -, E, hEm, α, -, r, -, he, hd, rfl⟩ := h
  exact he.borel hx hl hEm ∅ hd

/-- First-order definability of `IsCodeEval` bundled as a binary relation on
`(C, E)` and `(α, r)` (with `X, l` fixed parameters). -/
theorem def_isCodeEval_pair (hx : X ∈ V) (hl : l ∈ V) :
    Definable2 V fun p q ↦ ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
      p = ZFSet.pair C E ∧ q = ZFSet.pair α r ∧ IsCodeEval V X l C E α r := by
  have hT : tuples V X l ∈ V := tuples_mem _ hx _ hl
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans (omega_mem (M := V)) (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans (omega_mem (M := V)) (zfNat_mem_omega 2)
  have hsnoc : ∀ a ∈ V, ∀ b ∈ V, snocSeq a b ∈ V := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have h : Definable2 V fun p q ↦
      ∃ C ∈ V, ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        p = ZFSet.pair C E ∧ q = ZFSet.pair α r ∧
        α.IsOrdinal ∧ IsFunction E ∧ IsFunction r ∧ dom r = dom E ∧
        (∀ s ∈ dom E, apply r s ∈ α) ∧
        ∀ s ∈ dom E,
          (∃ i ∈ l, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
            ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k))) ∈ C ∧
            ∀ t ∈ V, t ∈ apply E s ↔ t ∈ tuples V X l ∧ apply (apply t i) j = k) ∨
          (ZFSet.pair s (zfNat 0) ∈ C ∧
            snocSeq s (zfNat 0) ∈ dom E ∧
            apply r (snocSeq s (zfNat 0)) ∈ apply r s ∧
            ∀ t ∈ V, t ∈ apply E s ↔
              t ∈ tuples V X l ∧ t ∉ apply E (snocSeq s (zfNat 0))) ∨
          (ZFSet.pair s (zfNat 1) ∈ C ∧
            (∀ k ∈ ZFSet.omega.{u},
              snocSeq s k ∈ dom E ∧ apply r (snocSeq s k) ∈ apply r s) ∧
            ∀ t ∈ V, t ∈ apply E s ↔
              t ∈ tuples V X l ∧ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k)) := by
    zfdef [definable1_isOrdinal, definable1_isFunction, def_snocSeq, hsnoc, def_app, app_mem]
  refine h.of_iff fun ρ _ ↦ ?_
  refine exists_congr fun C ↦ and_congr_right fun hCm ↦
    exists_congr fun E ↦ and_congr_right fun hEm ↦
    exists_congr fun α ↦ and_congr_right fun hαm ↦
    exists_congr fun r ↦ and_congr_right fun hrm ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨hord, heF, hrF, hdom, hrk, hnd⟩
    refine ⟨hord, heF, hrF, hdom, hrk, fun s hs ↦ ?_⟩
    have hsm : s ∈ V := trans (dom_mem hEm) hs
    have hEs : apply E s ∈ V := apply_mem hEm hsm
    rcases hnd s hs with ⟨i, hi, j, hj, k, hk, hc, hiff⟩ |
      ⟨hc, hch, hr, hiff⟩ | ⟨hc, hch, hiff⟩
    · left
      refine ⟨i, hi, j, hj, k, hk, hc, ?_⟩
      rw [ext_in_V hEs (cylSet_mem_V hx hl (TransitiveModel.trans hl hi)
        (TransitiveModel.trans omega_mem hj) (TransitiveModel.trans omega_mem hk))]
      exact fun t ht ↦ (hiff t ht).trans (by rw [cylSet, ZFSet.mem_sep])
    · right; left
      refine ⟨hc, hch, hr, ?_⟩
      rw [ext_in_V hEs (neg_mem _ hT _ (apply_mem hEm (hsnoc s hsm _ h0)))]
      exact fun t ht ↦ (hiff t ht).trans mem_neg.symm
    · right; right
      have hUm : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ apply E (snocSeq s k))
          (tuples V X l) ∈ V :=
        sep_mem_of_definable (by zfdef [def_snocSeq, hsnoc, def_app, app_mem]) hT
      refine ⟨hc, hch, ?_⟩
      rw [ext_in_V hEs hUm]
      exact fun t ht ↦ (hiff t ht).trans (by rw [ZFSet.mem_sep])
  · intro hev
    refine ⟨hev.ord, hev.eFun, hev.rFun, hev.dom_eq, hev.rank_mem, fun s hs ↦ ?_⟩
    rcases hev.node s hs with ⟨i, hi, j, hj, k, hk, hc, heq⟩ |
      ⟨hc, hch, hr, heq⟩ | ⟨hc, hch, heq⟩
    · left; exact ⟨i, hi, j, hj, k, hk, hc, fun t _ ↦ by rw [heq, cylSet, ZFSet.mem_sep]⟩
    · right; left; exact ⟨hc, hch, hr, fun t _ ↦ by rw [heq, mem_neg]⟩
    · right; right; exact ⟨hc, hch, fun t _ ↦ by rw [heq, ZFSet.mem_sep]⟩

/-- First-order definability of `HasEval V X l C A` (with `X, l` fixed parameters). -/
theorem def_hasEval (hx : X ∈ V) (hl : l ∈ V) :
    Definable2 V fun C A ↦ HasEval V X l C A := by
  have hB : codeBase l ∈ V := codeBase_mem hl
  have hev := def_isCodeEval_pair hx hl
  have h : Definable2 V fun C A ↦
      C ⊆ codeBase l ∧
      (∀ s ∈ V, ∀ l₁ ∈ V, ∀ l₂ ∈ V,
        ZFSet.pair s l₁ ∈ C → ZFSet.pair s l₂ ∈ C → l₁ = l₂) ∧
      ∃ E ∈ V, ∃ α ∈ V, ∃ r ∈ V,
        (∃ C' ∈ V, ∃ E' ∈ V, ∃ α' ∈ V, ∃ r' ∈ V,
          ZFSet.pair C E = ZFSet.pair C' E' ∧
          ZFSet.pair α r = ZFSet.pair α' r' ∧
          IsCodeEval V X l C' E' α' r') ∧
        ∅ ∈ dom E ∧ apply E ∅ = A := by
    zfdef [hev, def_app, app_mem]
  refine h.of_iff fun ρ hρ ↦ ?_
  unfold HasEval IsDetCode
  refine and_congr_right fun _ ↦ and_congr ?_ ?_
  · constructor
    · intro hd s l₁ l₂ h1 h2
      have hp1 : ZFSet.pair s l₁ ∈ V := TransitiveModel.trans (hρ 0) h1
      have hp2 : ZFSet.pair s l₂ ∈ V := TransitiveModel.trans (hρ 0) h2
      exact hd s (fst_mem_of_pair_mem hp1) l₁ (snd_mem_of_pair_mem hp1)
        l₂ (snd_mem_of_pair_mem hp2) h1 h2
    · exact fun hd s _ l₁ _ l₂ _ h1 h2 ↦ hd s l₁ l₂ h1 h2
  · refine exists_congr fun E ↦ and_congr_right fun hEm ↦
      exists_congr fun α ↦ and_congr_right fun hαm ↦
      exists_congr fun r ↦ and_congr_right fun hrm ↦ and_congr_left fun _ ↦ ?_
    constructor
    · rintro ⟨C', -, E', -, α', -, r', -, he1, he2, hc⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he2
      exact hc
    · intro hc
      exact ⟨ρ 0, hρ 0, E, hEm, α, hαm, r, hrm, rfl, rfl, hc⟩

end TopologyByExample.Forcing.CaptureBorelStep
