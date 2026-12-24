/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageBorelUltra

/-!
# Tag partitions, maximal-antichain reduction, and condition remapping

Provides the clean, `hval`-free bridge for pushing `L` (Laver fan) and
Case 2 (`C_l ↾ B`) rows across extra-vertex arities `n → n + k`:

1. `TagPartition`: partitions `aleph1In M.carrier` into `ω`-many disjoint
   copies of `aleph1In M.carrier` (`sliceUpTo n`, `baseTag`, `projTag n`),
   with `exists_tagPartition` via `size_product`.
2. `completeEmbed_of_predense_max_antichain`: turns `mono`, `incompat`, and
   predensity of maximal antichains into `CompleteEmbedding.reduction` (and
   hence a full `CompleteEmbedding`).
3. `borel_max_antichain_stays_max`: any maximal antichain of a ccc Borel
   cone `C_l ↾ B` in `W₀` remains maximal in `W₁ ⊇ W₀` (with fixed `X ∈ W₀`)
   via `exists_positive_inter_of_countable_cover`.
4. `TagPartition.remapEntry` and `TagPartition.remapCond`: remap guide
   entries on `C.pool j` into `sliceUpTo n`, preserving `C.Valid`,
   commuting with `restrict`, and absorbing under `n ≤ m`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta

/-! ### 1. `ω`-partition of `aleph1In M.carrier` -/

/-- An internal injection `ω × aleph1In M ↪ aleph1In M`, yielding cumulative
slices `sliceUpTo n` and projections `projTag n : aleph1In M → sliceUpTo n`. -/
structure TagPartition (M : CTM.{u}) where
  /-- The underlying injection `ZFSet.omega × aleph1In M ↪ aleph1In M`. -/
  enc : ZFSet.{u}
  /-- Membership of `enc` in `M.carrier`. -/
  enc_mem : enc ∈ M.carrier
  /-- Injectivity proof inside `M.carrier`. -/
  enc_inj : IsInjection (ZFSet.prod ZFSet.omega.{u} (aleph1In M.carrier))
    (aleph1In M.carrier) enc

namespace TagPartition

variable {M : CTM.{u}}

/-- Every `CTM` admits a `TagPartition`. -/
theorem exists_tagPartition (M : CTM.{u}) : Nonempty (TagPartition M) := by
  have hinj := size_product (V := M.carrier) 1 omega_mem aleph1In_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)
  obtain ⟨enc, hm, hi⟩ := hinj
  exact ⟨⟨enc, hm, hi⟩⟩

/-- Canonical base tag in slice `0`. -/
def baseTag (P : TagPartition M) : ZFSet.{u} :=
  apply P.enc (ZFSet.pair (zfNat 0) ∅)

/-- `baseTag` belongs to `aleph1In M.carrier`. -/
theorem baseTag_mem (P : TagPartition M) : P.baseTag ∈ aleph1In M.carrier :=
  apply_mem_codomain P.enc_inj.1
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, omega_subset_aleph1In ZFSet.omega_zero⟩)

/-- Tag embedding of slice `m : ℕ`. -/
def sliceTag (P : TagPartition M) (m : ℕ) (η : ZFSet.{u}) : ZFSet.{u} :=
  apply P.enc (ZFSet.pair (zfNat m) η)

/-- `sliceTag m η` belongs to `aleph1In M.carrier` for `η ∈ aleph1In M.carrier`. -/
theorem sliceTag_mem (P : TagPartition M) (m : ℕ) {η : ZFSet.{u}}
    (hη : η ∈ aleph1In M.carrier) : P.sliceTag m η ∈ aleph1In M.carrier :=
  apply_mem_codomain P.enc_inj.1 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hη⟩)

/-- `sliceTag` is jointly injective in `(m, η)`. -/
theorem sliceTag_inj (P : TagPartition M) {m₁ m₂ : ℕ} {η₁ η₂ : ZFSet.{u}}
    (h₁ : η₁ ∈ aleph1In M.carrier) (h₂ : η₂ ∈ aleph1In M.carrier)
    (heq : P.sliceTag m₁ η₁ = P.sliceTag m₂ η₂) : m₁ = m₂ ∧ η₁ = η₂ := by
  have hp₁ := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₁, h₁⟩
  have hp₂ := ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m₂, h₂⟩
  have hg₁ := CaptureVertices.graph P.enc_inj.1 hp₁
  have hg₂ := CaptureVertices.graph P.enc_inj.1 hp₂
  have h := P.enc_inj.2 _ hp₁ _ hp₂ _ (P.sliceTag_mem m₁ h₁) hg₁ (heq ▸ hg₂)
  obtain ⟨hm, hη⟩ := ZFSet.pair_inj.mp h
  exact ⟨zfNat_injective hm, hη⟩

/-- Predicate stating that `ξ` belongs to one of the slices `0, …, n`. -/
def InSliceUpTo (P : TagPartition M) (n : ℕ) (ξ : ZFSet.{u}) : Prop :=
  ∃ m ≤ n, ∃ η ∈ aleph1In M.carrier, ξ = P.sliceTag m η

/-- `baseTag` lies in `InSliceUpTo n` for every `n : ℕ`. -/
theorem baseTag_inSlice (P : TagPartition M) (n : ℕ) : P.InSliceUpTo n P.baseTag :=
  ⟨0, Nat.zero_le n, ∅, omega_subset_aleph1In ZFSet.omega_zero, rfl⟩

/-- `InSliceUpTo` is monotone in `n`. -/
theorem InSliceUpTo.mono (P : TagPartition M) {n m : ℕ} {ξ : ZFSet.{u}}
    (hnm : n ≤ m) (h : P.InSliceUpTo n ξ) : P.InSliceUpTo m ξ :=
  let ⟨r, hr, η, hη, he⟩ := h; ⟨r, hr.trans hnm, η, hη, he⟩

/-- Every element of `InSliceUpTo n` lies in `aleph1In M.carrier`. -/
theorem InSliceUpTo.mem (P : TagPartition M) {n : ℕ} {ξ : ZFSet.{u}}
    (h : P.InSliceUpTo n ξ) : ξ ∈ aleph1In M.carrier := by
  obtain ⟨m, -, η, hη, rfl⟩ := h; exact P.sliceTag_mem m hη

/-- Definability of `InSliceUpTo n` inside `M.carrier`. -/
theorem def_inSliceUpTo (P : TagPartition M) (n : ℕ) :
    Definable1 M.carrier (P.InSliceUpTo n) := by
  have _ := P.enc_mem
  have h1 : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hnw : zfNat.{u} (n + 1) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + 1)
  have hnm : zfNat.{u} (n + 1) ∈ M.carrier := TransitiveModel.trans h1 hnw
  have _ : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hd : Definable1 M.carrier fun ξ ↦
      ∃ w ∈ zfNat (n + 1), ∃ η ∈ aleph1In M.carrier,
        ZFSet.pair (ZFSet.pair w η) ξ ∈ P.enc := by zfdef
  exact hd.of_iff fun ρ _ ↦ by
    constructor
    · rintro ⟨w, hw, η, hη, hp⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnw hw)
      have hm : m ≤ n := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hw)
      exact ⟨m, hm, η, hη, (apply_eq_of_mem (isFunction_of_isFunc P.enc_inj.1) hp).symm⟩
    · rintro ⟨m, hm, η, hη, he⟩
      refine ⟨zfNat m, zfNat_mem_iff.mpr (Nat.lt_succ_of_le hm), η, hη, ?_⟩
      rw [he]
      exact CaptureVertices.graph P.enc_inj.1 (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega m, hη⟩)

/-- Projection sending tags in `InSliceUpTo n` to themselves and all others
to `P.baseTag`. -/
def projTag (P : TagPartition M) (n : ℕ) (ξ : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (P.InSliceUpTo n ξ)
  if P.InSliceUpTo n ξ then ξ else P.baseTag

/-- `projTag n ξ` always lands in `InSliceUpTo n`. -/
theorem projTag_inSlice (P : TagPartition M) (n : ℕ) (ξ : ZFSet.{u}) :
    P.InSliceUpTo n (P.projTag n ξ) := by
  unfold projTag; split_ifs with h
  · exact h
  · exact P.baseTag_inSlice n

/-- `projTag n ξ ∈ aleph1In M.carrier`. -/
theorem projTag_mem (P : TagPartition M) (n : ℕ) (ξ : ZFSet.{u}) :
    P.projTag n ξ ∈ aleph1In M.carrier :=
  (P.projTag_inSlice n ξ).mem P

/-- `projTag n` fixes every element of `InSliceUpTo n`. -/
theorem projTag_eq_of_inSlice (P : TagPartition M) (n : ℕ) {ξ : ZFSet.{u}}
    (h : P.InSliceUpTo n ξ) : P.projTag n ξ = ξ := by
  unfold projTag; simp [h]

/-- `projTag n` is idempotent. -/
theorem projTag_idem (P : TagPartition M) (n : ℕ) (ξ : ZFSet.{u}) :
    P.projTag n (P.projTag n ξ) = P.projTag n ξ :=
  P.projTag_eq_of_inSlice n (P.projTag_inSlice n ξ)

/-- Absorption: for `n ≤ m`, `projTag m (projTag n ξ) = projTag n ξ`. -/
theorem projTag_absorb_left (P : TagPartition M) {n m : ℕ} (hnm : n ≤ m) (ξ : ZFSet.{u}) :
    P.projTag m (P.projTag n ξ) = P.projTag n ξ :=
  P.projTag_eq_of_inSlice m ((P.projTag_inSlice n ξ).mono P hnm)

/-- Absorption: for `n ≤ m`, `projTag n (projTag m ξ) = projTag n ξ`. -/
theorem projTag_absorb_right (P : TagPartition M) {n m : ℕ} (hnm : n ≤ m) (ξ : ZFSet.{u}) :
    P.projTag n (P.projTag m ξ) = P.projTag n ξ := by
  by_cases h1 : P.InSliceUpTo m ξ
  · rw [P.projTag_eq_of_inSlice m h1]
  · have h2 : ¬ P.InSliceUpTo n ξ := fun h ↦ h1 (h.mono P hnm)
    unfold projTag
    rw [ite_eq_right (fun h ↦ (h1 h).elim), ite_eq_left (P.baseTag_inSlice n),
      ite_eq_right (fun h ↦ (h2 h).elim)]

/-- Definability of `y = P.projTag n ξ` inside `M.carrier`. -/
theorem def_projTag (P : TagPartition M) (n : ℕ) :
    Definable2 M.carrier fun y ξ ↦ y = P.projTag n ξ := by
  have _ : P.baseTag ∈ M.carrier := TransitiveModel.trans aleph1In_mem P.baseTag_mem
  have hd := P.def_inSliceUpTo n
  have h : Definable2 M.carrier fun y ξ ↦
      (P.InSliceUpTo n ξ ∧ y = ξ) ∨ (¬ P.InSliceUpTo n ξ ∧ y = P.baseTag) := by
    zfdef [hd]
  exact h.of_iff fun ρ _ ↦ by
    dsimp only; unfold projTag; split_ifs with hs <;> simp [hs]

/-- First projection of a Kuratowski pair (returns `∅` on non-pairs). -/
def kfst (p : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (∃ a b, p = ZFSet.pair a b)
  if h : ∃ a b, p = ZFSet.pair a b then h.choose else ∅

/-- Second projection of a Kuratowski pair (returns `∅` on non-pairs). -/
def ksnd (p : ZFSet.{u}) : ZFSet.{u} :=
  have := Classical.propDecidable (∃ a b, p = ZFSet.pair a b)
  if h : ∃ a b, p = ZFSet.pair a b then h.choose_spec.choose else ∅

/-- First projection cancels `ZFSet.pair`. -/
theorem kfst_pair (a b : ZFSet.{u}) : kfst (ZFSet.pair a b) = a := by
  have hex : ∃ x y, ZFSet.pair a b = ZFSet.pair x y := ⟨a, b, rfl⟩
  dsimp only [kfst]; rw [dite_eq_left hex]
  exact (ZFSet.pair_inj.mp hex.choose_spec.choose_spec).1.symm

/-- Second projection cancels `ZFSet.pair`. -/
theorem ksnd_pair (a b : ZFSet.{u}) : ksnd (ZFSet.pair a b) = b := by
  have hex : ∃ x y, ZFSet.pair a b = ZFSet.pair x y := ⟨a, b, rfl⟩
  dsimp only [ksnd]; rw [dite_eq_left hex]
  exact (ZFSet.pair_inj.mp hex.choose_spec.choose_spec).2.symm

/-- Remap a single entry `e = (r, ξ)` to `(r, P.projTag n ξ)`. -/
def remapEntry (P : TagPartition M) (n : ℕ) (e : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (kfst e) (P.projTag n (ksnd e))

/-- `remapEntry n (pair r ξ) = pair r (projTag n ξ)`. -/
theorem remapEntry_pair (P : TagPartition M) (n : ℕ) (r ξ : ZFSet.{u}) :
    P.remapEntry n (ZFSet.pair r ξ) = ZFSet.pair r (P.projTag n ξ) := by
  simp [remapEntry, kfst_pair, ksnd_pair]

/-- `remapEntry n` preserves `entries M.carrier true`. -/
theorem remapEntry_mem (P : TagPartition M) (n : ℕ) {e : ZFSet.{u}}
    (he : e ∈ entries M.carrier true) : P.remapEntry n e ∈ entries M.carrier true := by
  obtain ⟨r, hr, ξ, -, rfl⟩ := ZFSet.mem_prod.mp he
  rw [P.remapEntry_pair]
  exact ZFSet.pair_mem_prod.mpr ⟨hr, P.projTag_mem n ξ⟩

/-- `remapEntry n` is definable on `entries M.carrier true` inside `M.carrier`. -/
theorem def_remapEntry_on_entries (P : TagPartition M) (n : ℕ) :
    Definable2 M.carrier fun e' e ↦
      ∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, e = ZFSet.pair r ξ ∧ e' = P.remapEntry n e := by
  have hdp := P.def_projTag n
  have h : Definable2 M.carrier fun e' e ↦
      ∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, ∃ η ∈ M.carrier,
        e = ZFSet.pair r ξ ∧ η = P.projTag n ξ ∧ e' = ZFSet.pair r η := by
    zfdef [hdp]
  exact h.of_iff fun ρ _ ↦
    exists_congr fun r ↦ and_congr_right fun _ ↦
      exists_congr fun ξ ↦ and_congr_right fun hξ ↦
        ⟨fun ⟨η, _, hp, hη, he'⟩ ↦ ⟨hp, by rw [hp, P.remapEntry_pair, ← hη, he']⟩,
         fun ⟨hp, he'⟩ ↦ ⟨P.projTag n ξ,
           TransitiveModel.trans aleph1In_mem (P.projTag_mem n ξ), hp, rfl,
           by rw [hp, P.remapEntry_pair] at he'; exact he'⟩⟩

/-- Remap every entry in a condition `u : ZFSet` into slice `≤ n`. -/
def remapCond (P : TagPartition M) (n : ℕ) (u : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.range fun p : u ↦ ZFSet.pair (kfst p.val) (P.remapEntry n (ksnd p.val))

/-- Membership characterization of `remapCond` when `u` is a function. -/
theorem mem_remapCond {P : TagPartition M} {n : ℕ} {u z : ZFSet.{u}}
    (hu : IsFunction u) :
    z ∈ P.remapCond n u ↔
      ∃ j e, ZFSet.pair j e ∈ u ∧ z = ZFSet.pair j (P.remapEntry n e) := by
  rw [remapCond, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨p, hpu⟩, rfl⟩
    obtain ⟨j, e, rfl⟩ := hu.1 p hpu
    exact ⟨j, e, hpu, by simp [kfst_pair, ksnd_pair]⟩
  · rintro ⟨j, e, hje, rfl⟩
    exact ⟨⟨ZFSet.pair j e, hje⟩, by simp [kfst_pair, ksnd_pair]⟩

/-- `remapCond n u` is a function whenever `u` is a function. -/
theorem isFunction_remapCond (P : TagPartition M) (n : ℕ) {u : ZFSet.{u}}
    (hu : IsFunction u) : IsFunction (P.remapCond n u) := by
  refine ⟨fun z hz ↦ ?_, fun j e₁ e₂ h₁ h₂ ↦ ?_⟩
  · obtain ⟨j, e, -, rfl⟩ := (mem_remapCond hu).mp hz
    exact ⟨j, P.remapEntry n e, rfl⟩
  · obtain ⟨j₁, e₁', h₁', hp₁⟩ := (mem_remapCond hu).mp h₁
    obtain ⟨j₂, e₂', h₂', hp₂⟩ := (mem_remapCond hu).mp h₂
    obtain ⟨hj₁, he₁⟩ := ZFSet.pair_inj.mp hp₁
    obtain ⟨hj₂, he₂⟩ := ZFSet.pair_inj.mp hp₂
    subst hj₁; rw [hj₂] at h₁'
    rw [he₁, he₂, hu.2 j₂ e₁' e₂' h₁' h₂']

/-- `dom (P.remapCond n u) = dom u`. -/
theorem dom_remapCond (P : TagPartition M) (n : ℕ) {u : ZFSet.{u}}
    (hu : IsFunction u) : dom (P.remapCond n u) = dom u := by
  ext j; simp only [mem_dom]
  constructor
  · rintro ⟨e', he'⟩
    obtain ⟨j', e, hje, hp⟩ := (mem_remapCond hu).mp he'
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
    exact ⟨e, hje⟩
  · rintro ⟨e, hje⟩
    exact ⟨P.remapEntry n e, (mem_remapCond hu).mpr ⟨j, e, hje, rfl⟩⟩

/-- `apply (P.remapCond n u) j = P.remapEntry n (apply u j)`. -/
theorem apply_remapCond (P : TagPartition M) (n : ℕ) {u j : ZFSet.{u}}
    (hu : IsFunction u) (hj : j ∈ dom u) :
    apply (P.remapCond n u) j = P.remapEntry n (apply u j) :=
  apply_eq_of_mem (P.isFunction_remapCond n hu)
    ((mem_remapCond hu).mpr ⟨j, apply u j, pair_apply_mem hu hj, rfl⟩)

/-- `remapCond` commutes with `restrict`. -/
theorem restrict_remapCond (P : TagPartition M) (n : ℕ) {u j : ZFSet.{u}}
    (hu : IsFunction u) :
    restrict (P.remapCond n u) j = P.remapCond n (restrict u j) := by
  have hur : IsFunction (P.remapCond n u) := P.isFunction_remapCond n hu
  have hru : IsFunction (restrict u j) :=
    ⟨fun z hz ↦ hu.1 z (mem_restrict.mp hz).1,
     fun a b₁ b₂ h1 h2 ↦ hu.2 a b₁ b₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  ext z; rw [mem_restrict, mem_remapCond hru]
  constructor
  · rintro ⟨hz, k, hk, e', heq⟩
    obtain ⟨k', e, hke, hp⟩ := (mem_remapCond hu).mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (heq.symm.trans hp)
    exact ⟨k, e, pair_mem_restrict.mpr ⟨hke, hk⟩, heq⟩
  · rintro ⟨k, e, hke, rfl⟩
    obtain ⟨hku, hk⟩ := pair_mem_restrict.mp hke
    exact ⟨(mem_remapCond hu).mpr ⟨k, e, hku, rfl⟩, k, hk, P.remapEntry n e, rfl⟩

/-- `remapCond n` preserves `C.Valid j`. -/
theorem valid_remapCond (P : TagPartition M) (n : ℕ) {C : Plan M.carrier true}
    {j u : ZFSet.{u}} (hu : C.Valid j u) (hjm : j ∈ M.carrier) :
    C.Valid j (P.remapCond n u) := by
  have hrem_m : P.remapCond n u ∈ M.carrier := by
    have _ := hu.mem
    have _ := hjm
    have _ : entries M.carrier true ∈ M.carrier := entries_mem true
    have hEq : P.remapCond n u =
        ZFSet.sep (fun z ↦ ∃ k ∈ dom u, ∃ e ∈ entries M.carrier true,
          ∃ e' ∈ entries M.carrier true, ZFSet.pair k e ∈ u ∧
            (∃ r ∈ M.carrier, ∃ ξ ∈ M.carrier, e = ZFSet.pair r ξ ∧ e' = P.remapEntry n e) ∧
            z = ZFSet.pair k e')
          (ZFSet.prod (dom u) (entries M.carrier true)) := by
      ext z; rw [mem_remapCond hu.fn, ZFSet.mem_sep]
      constructor
      · rintro ⟨k, e, hke, rfl⟩
        obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hu.sub hke)
        obtain ⟨r, hr, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨_, hke⟩, P.remapEntry_mem n he⟩,
          k, mem_dom.mpr ⟨_, hke⟩, ZFSet.pair r ξ, he, P.remapEntry n (ZFSet.pair r ξ),
          P.remapEntry_mem n he, hke,
          ⟨r, TransitiveModel.trans (letters_mem (V := M.carrier)) hr,
           ξ, TransitiveModel.trans aleph1In_mem hξ, rfl, rfl⟩, rfl⟩
      · rintro ⟨-, k, -, e, -, e', -, hke, ⟨-, -, -, -, -, he'⟩, rfl⟩
        exact ⟨k, e, hke, by rw [he']⟩
    rw [hEq]
    have hde := P.def_remapEntry_on_entries n
    exact sep_mem_of_definable (by zfdef [hde]) (prod_mem (dom_mem hu.mem) (entries_mem true))
  refine ⟨hrem_m, ?_, P.isFunction_remapCond n hu.fn,
    by rw [P.dom_remapCond n hu.fn]; exact hu.bound, ?_⟩
  · intro z hz
    obtain ⟨k, e, hke, rfl⟩ := (mem_remapCond hu.fn).mp hz
    obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hu.sub hke)
    exact ZFSet.pair_mem_prod.mpr ⟨hk, P.remapEntry_mem n he⟩
  · have hgeq : guide (P.remapCond n u) C.indices = guide u C.indices := by
      ext z; constructor
      · intro hz
        obtain ⟨k, _, r, hr, rfl, ξ, hkr⟩ := ZFSet.mem_pairSep.mp hz
        obtain ⟨k', e, hke, hp⟩ := (mem_remapCond hu.fn).mp hkr
        obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨r₀, _, ξ₀, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hu.sub hke)).2
        rw [P.remapEntry_pair] at he
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
        exact pair_mem_guide.mpr ⟨hr, ξ₀, hke⟩
      · intro hz
        obtain ⟨k, _, r, hr, rfl, ξ, hkr⟩ := ZFSet.mem_pairSep.mp hz
        exact pair_mem_guide.mpr ⟨hr, P.projTag n ξ,
          (mem_remapCond hu.fn).mpr ⟨k, ZFSet.pair r ξ, hkr, by rw [P.remapEntry_pair]⟩⟩
    rw [hgeq]; exact hu.pattern

end TagPartition

/-! ### 2. `CompleteEmbedding.reduction` from predensity of maximal antichains -/

/-- If `i : Q → P` preserves order and incompatibility and maps every maximal
antichain of `Q` to a predense subset of `P`, then `i` satisfies
`CompleteEmbedding.reduction`. -/
theorem reduction_of_predense_max_antichain {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q P : ForcingPoset M} {fn : ZFSet.{u}}
    (hfn_m : fn ∈ M)
    (hpred : ∀ 𝒜 ∈ M, Q.IsAntichain 𝒜 →
      (∀ q ∈ Q.P, ∃ r ∈ 𝒜, Q.Compat q r) →
      ∀ p ∈ P.P, ∃ r ∈ 𝒜, P.Compat (apply fn r) p) :
    ∀ p ∈ P.P, ∃ q ∈ Q.P, ∀ q' ∈ Q.P, Q.Le q' q → P.Compat (apply fn q') p := by
  intro p hp
  have hpm : p ∈ M := TransitiveModel.trans P.P_mem hp
  let D := ZFSet.sep (fun q ↦ P.Incompat (apply fn q) p) Q.P
  have hDm : D ∈ M := by
    have _ := Q.P_mem; have _ := P.P_mem; have _ := P.le_mem; have _ := hfn_m; have _ := hpm
    have hinc : Definable1 M fun q ↦ ¬ ∃ w ∈ P.P, P.Le w (apply fn q) ∧ P.Le w p := by
      zfdef [def_app, app_mem, CapturePatterns.le_def P]
    exact sep_mem_of_definable (hinc.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  obtain ⟨𝒜, h𝒜a, h𝒜D, h𝒜max⟩ := exists_max_antichain_in_subset Q hDm ZFSet.sep_subset
  obtain ⟨h𝒜m, h𝒜anti⟩ := (mem_antichainsIn Q).mp h𝒜a
  let E := ZFSet.sep (fun q ↦ ∀ r ∈ 𝒜, Q.Incompat q r) Q.P
  have hEm : E ∈ M := by
    have _ := Q.P_mem; have _ := Q.le_mem; have _ := h𝒜m
    have hinc : Definable1 M fun q ↦ ∀ r ∈ 𝒜, ¬ ∃ w ∈ Q.P, Q.Le w q ∧ Q.Le w r := by
      zfdef [CapturePatterns.le_def Q]
    exact sep_mem_of_definable (hinc.of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
  have hE_ne : ∃ q, q ∈ E := by
    by_contra hno; push Not at hno
    have hmax_all : ∀ q ∈ Q.P, ∃ r ∈ 𝒜, Q.Compat q r := fun q hq ↦ by
      by_contra hnone; push Not at hnone
      exact hno q (ZFSet.mem_sep.mpr ⟨hq, hnone⟩)
    obtain ⟨r, hr𝒜, hcomp⟩ := hpred 𝒜 h𝒜m h𝒜anti hmax_all p hp
    exact (ZFSet.mem_sep.mp (h𝒜D hr𝒜)).2 hcomp
  obtain ⟨q, hqE⟩ := hE_ne
  obtain ⟨hqQ, hq_inc⟩ := ZFSet.mem_sep.mp hqE
  refine ⟨q, hqQ, fun q' hq' hle ↦ ?_⟩
  by_contra hinc
  obtain ⟨r, hr𝒜, w, hw, hwr, hwq'⟩ := h𝒜max q' (ZFSet.mem_sep.mpr ⟨hq', hinc⟩)
  exact hq_inc r hr𝒜 ⟨w, hw, hwr.trans hle, hwq'⟩

/-! ### 3. Maximal antichains in `C_l ↾ B` stay maximal in larger models -/

/-- Helper: finite tuples over `X ∈ W₀` are absolute between `W₀ ⊆ W₁`. -/
private theorem tuples_sub_of_omega {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀]
    [TransitiveModel W₁] (hsub : W₀ ⊆ W₁) {X l : ZFSet.{u}}
    (hx₀ : X ∈ W₀) (hl : l ∈ ZFSet.omega.{u}) :
    tuples W₁ X l ⊆ tuples W₀ X l := by
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hl
  clear hl
  induction k with
  | zero =>
    intro z hz
    have hzf := (mem_tuples (hsub hx₀) (zfNat_mem_omega 0)).mp hz
    have hz0 : z = ∅ := ZFSet.ext fun w ↦
      ⟨fun hw ↦ by
          obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hw)
          exact (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim,
       fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    rw [hz0]
    exact (mem_tuples hx₀ (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun a ha ↦ (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim⟩
  | succ k ih =>
    intro z hz
    have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
    have hkW₀ : zfNat.{u} k ∈ W₀ := TransitiveModel.trans omega_mem hkw
    have hsucc : zfNat.{u} (k + 1) = insert (zfNat k) (zfNat k) := rfl
    have hzf := (mem_tuples (hsub hx₀) (zfNat_mem_omega (k + 1))).mp hz
    let z' := restrict z (zfNat k)
    have hz'f : ZFSet.IsFunc (zfNat k) X z' := by
      refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
      · obtain ⟨hwz, a, ha, b, he⟩ := mem_restrict.mp hw
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hzf.1 (he ▸ hwz))).2⟩
      · obtain ⟨b, hb, hu⟩ := hzf.2 a (hsucc ▸ ZFSet.mem_insert_of_mem _ ha)
        exact ⟨b, pair_mem_restrict.mpr ⟨hb, ha⟩, fun b' hb' ↦ hu b' (mem_restrict.mp hb').1⟩
    have hz'_in : z' ∈ tuples W₀ X (zfNat k) :=
      ih ((mem_tuples (hsub hx₀) hkw).mpr hz'f)
    have hz'_m : z' ∈ W₀ := TransitiveModel.trans (tuples_mem _ hx₀ _ hkW₀) hz'_in
    have hx_val : apply z (zfNat k) ∈ X :=
      apply_mem_codomain hzf (by rw [hsucc]; exact ZFSet.mem_insert _ _)
    have hx_m : apply z (zfNat k) ∈ W₀ := TransitiveModel.trans hx₀ hx_val
    have hz_eq : z = insert (ZFSet.pair (zfNat k) (apply z (zfNat k))) z' := by
      ext w; constructor
      · intro hw
        obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hzf.1 hw)
        rw [hsucc] at ha
        rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
        · rw [apply_eq_of_mem (isFunction_of_isFunc hzf) hw]
          exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hw, hak⟩)
      · intro hw
        rcases ZFSet.mem_insert_iff.mp hw with rfl | hw'
        · exact CaptureVertices.graph hzf (by rw [hsucc]; exact ZFSet.mem_insert _ _)
        · exact (mem_restrict.mp hw').1
    rw [mem_tuples hx₀ (zfNat_mem_omega (k + 1))]
    exact ⟨by
        have hzm : z ∈ W₀ := hz_eq ▸ insert_mem (pair_mem hkW₀ hx_m) hz'_m
        have := hzf; exact hzf.1, hzf.2⟩

/-- For fixed `X ∈ W₀ ⊆ W₁`, `l ∈ ω`, and `B ∈ positives W₀ X l`, every
maximal antichain `𝒜 ∈ W₀` of a ccc Borel cone `restrictBelow hx₀ hl₀ hB₀`
remains maximal in `restrictBelow hx₁ hl₁ hB₁` (so every positive Borel
set `A ∈ W₁` below `B` has positive intersection with some `C ∈ 𝒜`). -/
theorem borel_max_antichain_stays_max
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    (hsub : W₀ ⊆ W₁) {X l B 𝒜 : ZFSet.{u}}
    (hx₀ : X ∈ W₀) (hl : l ∈ ZFSet.omega.{u}) (hB₀ : B ∈ positives W₀ X l)
    (hccc : HasCCC W₀ (restrictBelow hx₀ (TransitiveModel.trans omega_mem hl) hB₀))
    (h𝒜m : 𝒜 ∈ W₀)
    (h𝒜anti : (restrictBelow hx₀ (TransitiveModel.trans omega_mem hl) hB₀).IsAntichain 𝒜)
    (h𝒜max : ∀ C ∈ (restrictBelow hx₀ (TransitiveModel.trans omega_mem hl) hB₀).P,
      ∃ D ∈ 𝒜, (restrictBelow hx₀ (TransitiveModel.trans omega_mem hl) hB₀).Compat C D)
    {A : ZFSet.{u}} (hAm : A ∈ W₁)
    (hAp : A ∈ positives W₁ X l) (hAB : A ⊆ B) :
    ∃ D ∈ 𝒜, Positive W₁ X l (A ∩ D) := by
  have hl₀ : l ∈ W₀ := TransitiveModel.trans omega_mem hl
  have h𝒜cnt₀ : IsCountableIn W₀ 𝒜 := hccc 𝒜 h𝒜m h𝒜anti
  have h𝒜cnt₁ : IsCountableIn W₁ 𝒜 := by
    obtain ⟨g, hgm, hgi⟩ := h𝒜cnt₀; exact ⟨g, hsub hgm, hgi⟩
  have h𝒜b₀ : ∀ D ∈ 𝒜, D ∈ borel W₀ X l := fun D hD ↦
    (mem_positives.mp (mem_restrictBelow.mp (h𝒜anti.1 hD)).1).1
  let U := ZFSet.sUnion 𝒜
  have hUm : U ∈ W₀ := sUnion_mem h𝒜m
  have hUb₀ : U ∈ borel W₀ X l := (borel_closed hx₀ hl₀).join 𝒜 h𝒜m h𝒜b₀ h𝒜cnt₀
  have hBm₀ : B ∈ W₀ := TransitiveModel.trans (positives_mem hx₀ hl₀) hB₀
  have hBU_m : B \ U ∈ W₀ := sdiff_mem hBm₀ hUm
  have hBU_b₀ : B \ U ∈ borel W₀ X l := by
    have hEq : B \ U = B ∩ (tuples W₀ X l \ U) := ZFSet.ext fun z ↦ by
      simp only [ZFSet.mem_sdiff, ZFSet.mem_inter]
      exact ⟨fun ⟨hzB, hzn⟩ ↦ ⟨hzB, borel_sub hx₀ hl₀ (mem_positives.mp hB₀).1 hzB, hzn⟩,
        fun ⟨hzB, _, hzn⟩ ↦ ⟨hzB, hzn⟩⟩
    rw [hEq]; exact borel_inter hx₀ hl₀ (mem_positives.mp hB₀).1
      ((borel_closed hx₀ hl₀).compl U hUb₀)
  have hBU_not_pos₀ : ¬ Positive W₀ X l (B \ U) := fun hp ↦ by
    have hpos : B \ U ∈ positives W₀ X l := mem_positives.mpr ⟨hBU_b₀, hp⟩
    have hP : B \ U ∈ (restrictBelow hx₀ hl₀ hB₀).P :=
      mem_restrictBelow.mpr ⟨hpos, fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1⟩
    obtain ⟨D, hD, E, hE, hEB, hED⟩ := h𝒜max (B \ U) hP
    obtain ⟨hEp, -, -, -, hEs1⟩ := restrictBelow_le.mp hEB
    obtain ⟨-, -, -, -, hEs2⟩ := restrictBelow_le.mp hED
    obtain ⟨z, _, _, _, hzE⟩ := (mem_positives.mp hEp).2 ∅ (empty_mem W₀)
      (ZFSet.empty_subset _) isCountableIn_empty
    exact (ZFSet.mem_sdiff.mp (hEs1 hzE)).2 (ZFSet.mem_sUnion.mpr ⟨D, hD, hEs2 hzE⟩)
  unfold Positive at hBU_not_pos₀; push Not at hBU_not_pos₀
  obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hE₀all⟩ := hBU_not_pos₀
  have hAU_pos₁ : Positive W₁ X l (A ∩ U) := by
    intro E hEm hEX hEc
    have hE₀c₁ : IsCountableIn W₁ E₀ := by
      obtain ⟨g, hgm, hgi⟩ := hE₀c; exact ⟨g, hsub hgm, hgi⟩
    let E' := E ∪ E₀
    have hE'm : E' ∈ W₁ := union_mem hEm (hsub hE₀m)
    have hE'X : E' ⊆ X := fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hEX ·) (hE₀X ·)
    have hE'c : IsCountableIn W₁ E' := isCountableIn_union hEm (hsub hE₀m) hEc hE₀c₁
    obtain ⟨z, hzt, hzd, hza, hzA⟩ := (mem_positives.mp hAp).2 E' hE'm hE'X hE'c
    have hzt₀ : z ∈ tuples W₀ X l := tuples_sub_of_omega hsub hx₀ hl hzt
    have hzU : z ∈ U := by
      by_contra hznU
      exact hE₀all z hzt₀ hzd (fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inr hx')))
        (ZFSet.mem_sdiff.mpr ⟨hAB hzA, hznU⟩)
    exact ⟨z, hzt, hzd, fun i hi hx' ↦ hza i hi (ZFSet.mem_union.mpr (.inl hx')),
      ZFSet.mem_inter.mpr ⟨hzA, hzU⟩⟩
  have hsubU : A ∩ U ⊆ ZFSet.sUnion 𝒜 := fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
  have hAtup : A ∩ U ⊆ tuples W₁ X l :=
    fun _ hz ↦ borel_sub (hsub hx₀) (hsub hl₀) (mem_positives.mp hAp).1 (ZFSet.mem_inter.mp hz).1
  obtain ⟨D, hD, hAD⟩ := exists_positive_inter_of_countable_cover (hsub hx₀) (hsub hl₀)
    (hsub h𝒜m) h𝒜cnt₁ (inter_mem hAm (hsub hUm)) hAtup hAU_pos₁ hsubU
  exact ⟨D, hD, positive_mono hAD fun _ hz ↦
    ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1,
      (ZFSet.mem_inter.mp hz).2⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
