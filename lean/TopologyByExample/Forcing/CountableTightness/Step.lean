/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTightness.Chain
public import TopologyByExample.Forcing.CountableTightness.Heights
public import TopologyByExample.Forcing.CountableTightness.Transfer
import TopologyByExample.Forcing.TreePoset.Params

/-!
# The step of the construction

Let `h : K₁ ≅ K₂` be an isomorphism of countable elementary submodels which fixes the poset. A stage
of the construction consists of a condition of `K₁` and a zone. For each element of `K₁` a stage can
be extended such that the new condition belongs to this element if it is a dense set, and the new
zone and its image keep the given promise and are separated from a closed set at the given
index.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit ProperIteration
open FarRelationRows (fst snd sup ht pro fst_pair snd_pair fst_mem snd_mem sup_mem ht_mem pro_mem
  definable_fst definable_snd definable_sup definable_ht definable_pro definable_apply)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U A : ZFSet.{u}}
variable {K K₁ K₂ T T' ζ a' b e f h i j p q r s t u x y z γ θ Φ : ZFSet.{u}}

/-! ### The construction -/

/-- The stages of the construction: a condition of the submodel and a zone. -/
def stages (V : Set ZFSet.{u}) [TransitiveModel V] (X U A K ζ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun p T ↦ p ∈ K ∧ Good V X U A K ζ T) (conds V X U A) (powersetIn V (cells V X))

/-- The members of the set of stages. -/
theorem mem_stages : ZFSet.pair p T ∈ stages V X U A K ζ ↔
    p ∈ conds V X U A ∧ T ∈ powersetIn V (cells V X) ∧ p ∈ K ∧ Good V X U A K ζ T := pair_mem_sep

/-- One step of the construction, for the element `z` of the submodel. -/
def Step (V : Set ZFSet.{u}) [TransitiveModel V] (X U A K h z x y : ZFSet.{u}) : Prop :=
  (CondLe V X U A (fst y) (fst x) ∧ snd y ⊆ snd x ∧
    (∀ e ∈ sup (fst y), e ∉ sup (fst x) → e ∈ snd x)) ∧
  ((z ⊆ conds V X U A ∧ ∀ a ∈ conds V X U A, ∃ b ∈ z, CondLe V X U A b a) →
    ∃ r ∈ z, r ∈ K ∧ CondLe V X U A (fst y) r) ∧
  (∀ u ∈ conds V X U A, ∀ f ∈ pro u, z = ZFSet.pair u f → CondLe V X U A (fst x) u →
    Kept V X U f (fst y) u (snd y) ∧
      Kept V X U (apply h f) (apply h (fst y)) (apply h u) (mv V X h (snd y))) ∧
  (z ∈ X → ApartAt V U A z (snd y) ∧ ApartAt V U A (apply h z) (mv V X h (snd y)))

namespace Tame

variable (S : Tame V X U A)

include S

/-- The stages form a set in the model. -/
theorem stages_mem (hK : K ∈ V) (hζ : ζ ∈ V) : stages V X U A K ζ ∈ V := by
  have hd : Definable2 V fun p T : ZFSet.{u} ↦ p ∈ K ∧ Good V X U A K ζ T :=
    .and (.mem' (.var 0) (.const hK)) ((S.definable_good hK hζ).app (.var 1))
  exact pairSep_mem hd S.conds_mem (powersetIn_mem (cells_mem S.index_mem))

/-- The step relation is definable. -/
theorem definable_step (hK : K ∈ V) (hh : h ∈ V) : Definable3 V (Step V X U A K h) := by
  have hX := S.index_mem
  have hU := S.open_mem
  have hA := S.closed_mem
  have h1 := aleph1In_mem (M := V)
  have h2 := boxes_mem (V := V) hX
  have h3 := S.conds_mem
  have h4 := S.definable_condLe
  have h5 := S.definable_within
  have h6 := definable_apply hh
  have h7 := definable_mv hX hh
  unfold Step Kept Often ApartAt At
  zfdef [h4, h5, definable_fst, definable_snd, definable_sup, definable_pro, h6, h7] <;>
    first
    | exact fun _ ↦ fst_mem
    | exact fun _ ↦ snd_mem
    | exact fun _ ↦ sup_mem
    | exact fun _ ↦ pro_mem
    | exact fun _ ↦ apply_mem hh
    | exact fun _ hT ↦ ((mem_powersetIn (cells_mem hX)).mp (mv_mem hX hh hT)).1

/-- A promise can be kept with a smaller zone. -/
theorem exists_kept (hK : Model V θ K) (Z : Heights V K ζ) (hq : q ∈ conds V X U A)
    (hqK : q ∈ K) (hqu : CondLe V X U A q u) (hf : f ∈ pro u) (hT : Good V X U A K ζ T) :
    ∃ T' ∈ powersetIn V (cells V X), Good V X U A K ζ T' ∧ (∀ i ∈ X, ∀ x ∈ aleph1In V,
      ZFSet.pair i x ∈ T' → ZFSet.pair i x ∈ T) ∧ Kept V X U f q u T' := by
  obtain ⟨⟨hXK, hUK, hAK⟩, -, -, -, hpK⟩ := Spaces.pars_mem_model hK hq hqK
  have hg := hqu.2.2.2 f hf
  obtain ⟨-, hs, hc⟩ := (mem_ctbl S.proms_mem).mp (mem_conds hq).2.2.1
  obtain ⟨T', h1, h2, h3, h4⟩ := S.exists_keep hK hXK hUK hAK Z (hs hg)
    (hK.countable_subset hpK hc hg) hT
  exact ⟨T', h1, h2, h3, h4.mono fun z b h h' ↦
    ⟨(pair_mem_restr.mp h).1, (pair_mem_restr.mp h).2, h'⟩⟩

/-- The isomorphism preserves the order of the conditions. -/
theorem map_le (H : IsoPair V θ K₁ K₂ h) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (hp : p ∈ conds V X U A) (hpK : p ∈ K₁)
    (hq : q ∈ conds V X U A) (hqK : q ∈ K₁) (hqp : CondLe V X U A q p) :
    CondLe V X U A (apply h q) (apply h p) := by
  have h1 := (H.mem_iff (H.model₁.pair hqK hpK) hL).mp (S.le_iff.mpr ⟨hq, hp, hqp⟩)
  rw [hhL, H.map_pair hqK hpK] at h1
  exact (S.le_iff.mp h1).2.2

/-- **The step of the construction.** -/
theorem exists_step (H : IsoPair V θ K₁ K₂ h) (hP : conds V X U A ∈ K₁)
    (hh : apply h (conds V X U A) = conds V X U A) (hL : S.poset.le ∈ K₁)
    (hhL : apply h S.poset.le = S.poset.le) (Z : Heights V K₁ ζ) (hZ : Sweeps V K₁ ζ)
    (hz : z ∈ K₁) (hx : x ∈ stages V X U A K₁ ζ) :
    ∃ y ∈ stages V X U A K₁ ζ, Step V X U A K₁ h z x y := by
  obtain ⟨p, hp, T, hT, rfl, hpK, hTg⟩ := ZFSet.mem_pairSep.mp hx
  have hK := H.model₁
  have hX := S.index_mem
  obtain ⟨F, -⟩ := fixes_of_conds H hP hh hp hpK
  have hX2 : X ∈ K₂ := F.index ▸ H.image F.index_mem
  have hU2 : U ∈ K₂ := F.opens ▸ H.image F.open_mem
  have hA2 : A ∈ K₂ := F.closeds ▸ H.image F.closed_mem
  have hTV {T} (hT : T ∈ powersetIn V (cells V X)) : T ∈ V :=
    ((mem_powersetIn (cells_mem hX)).mp hT).1
  -- the dense set
  obtain ⟨q, hq, hqK, hqp, hqT, hqd⟩ : ∃ q ∈ conds V X U A, q ∈ K₁ ∧ CondLe V X U A q p ∧
      (∀ e ∈ sup q, e ∉ sup p → e ∈ T) ∧ ((z ⊆ conds V X U A ∧ ∀ a ∈ conds V X U A, ∃ b ∈ z,
        CondLe V X U A b a) → q ∈ z) := by
    by_cases hD : z ⊆ conds V X U A ∧ ∀ a ∈ conds V X U A, ∃ b ∈ z, CondLe V X U A b a
    · obtain ⟨q, hq, hqK, hqp, hqT⟩ := S.exists_dense_step hK hL Z hZ hp hpK hz hD.1 hD.2 hTg
      exact ⟨q, hD.1 hq, hqK, hqp, hqT, fun _ ↦ hq⟩
    · exact ⟨p, hp, hpK, .refl, fun _ h h' ↦ (h' h).elim, fun h ↦ (hD h).elim⟩
  -- the promise
  obtain ⟨T₁, hT₁, hT₁g, hT₁T, hk⟩ : ∃ T₁ ∈ powersetIn V (cells V X), Good V X U A K₁ ζ T₁ ∧
      T₁ ⊆ T ∧ ∀ u ∈ conds V X U A, ∀ f ∈ pro u, z = ZFSet.pair u f → CondLe V X U A p u →
        Kept V X U f q u T₁ ∧ Kept V X U (apply h f) (apply h q) (apply h u) (mv V X h T₁) := by
    by_cases hf : ∃ u ∈ conds V X U A, ∃ f ∈ pro u, z = ZFSet.pair u f ∧ CondLe V X U A p u
    swap
    · push Not at hf
      exact ⟨T, hT, hTg, fun _ h ↦ h, fun u hu f hf' he hpu ↦ (hf u hu f hf' he hpu).elim⟩
    obtain ⟨u, hu, f, hf, rfl, hpu⟩ := hf
    obtain ⟨huK, hfuK⟩ := hK.unpair hz
    have hqu := hqp.trans hpu
    obtain ⟨T₁, hT₁, h1, h2, h3⟩ := S.exists_kept hK Z hq hqK hqu hf hTg
    obtain ⟨-, hu', -, -, hup⟩ := fixes_of_conds H hP hh hu huK
    obtain ⟨-, hq', -, -, -⟩ := fixes_of_conds H hP hh hq hqK
    have hfu : apply h f ∈ pro (apply h u) :=
      hup ▸ (H.mem_iff hfuK (Spaces.pars_mem_model hK hu huK).2.2.2.2).mp hf
    obtain ⟨T₂, hT₂, h4, h5, h6⟩ := S.exists_kept H.model₂ (F.heights Z) hq' (H.image hqK)
      (S.map_le H hL hhL hu huK hq hqK hqu) hfu (F.map_good S Z h1)
    obtain ⟨T₃, hT₃, h7, h8, h9⟩ := F.exists_preimage S Z h1 (hTV hT₂) h4 h5
    refine ⟨T₃, hT₃, h7, fun _ h ↦ subset_of_pairs hX hT₁ h2 (h8 h), fun u' _ f' _ he _ ↦ ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h3.anti h8, h6.anti h9⟩
  -- the index
  obtain ⟨T₂, hT₂, hT₂g, hT₂T, hi⟩ : ∃ T₂ ∈ powersetIn V (cells V X), Good V X U A K₁ ζ T₂ ∧
      T₂ ⊆ T₁ ∧ (z ∈ X → ApartAt V U A z T₂ ∧ ApartAt V U A (apply h z) (mv V X h T₂)) := by
    by_cases hzX : z ∈ X
    swap
    · exact ⟨T₁, hT₁, hT₁g, fun _ h ↦ h, fun h ↦ (hzX h).elim⟩
    obtain ⟨T₂, hT₂, h1, h2, h3⟩ := S.exists_apart hK F.index_mem F.open_mem F.closed_mem Z hzX hz
      hT₁g
    obtain ⟨T₃, hT₃, h4, h5, h6⟩ := S.exists_apart H.model₂ hX2 hU2 hA2 (F.heights Z)
      ((F.map_index hz).mp hzX) (H.image hz) (F.map_good S Z h1)
    obtain ⟨T₄, hT₄, h7, h8, h9⟩ := F.exists_preimage S Z h1 (hTV hT₃) h4 h5
    exact ⟨T₄, hT₄, h7, fun _ h ↦ subset_of_pairs hX hT₂ h2 (h8 h), fun _ ↦
      ⟨h3.anti h8, h6.anti h9⟩⟩
  have hmv : mv V X h T₂ ⊆ mv V X h T₁ := fun e he ↦ by
    obtain ⟨i, -, x, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp he).1
    obtain ⟨h1, h2, j, hj, h3, h4⟩ := pair_mem_mv.mp he
    exact pair_mem_mv.mpr ⟨h1, h2, j, hj, hT₂T h3, h4⟩
  refine ⟨_, mem_stages.mpr ⟨hq, hT₂, hqK, hT₂g⟩, ?_, fun h ↦ ?_, fun u hu f hf he hpu ↦ ?_, ?_⟩
  · simp only [fst_pair, snd_pair]
    exact ⟨hqp, fun _ h ↦ hT₁T (hT₂T h), hqT⟩
  · rw [fst_pair]
    exact ⟨q, hqd h, hqK, .refl⟩
  · simp only [fst_pair, snd_pair] at hpu ⊢
    obtain ⟨h1, h2⟩ := hk u hu f hf he hpu
    exact ⟨h1.anti hT₂T, h2.anti hmv⟩
  · simpa only [snd_pair] using hi

/-- The first zone contains all points of the submodel. -/
theorem exists_first (hK : Model V θ K) (hXK : X ∈ K) (Z : Heights V K ζ) :
    ∃ T ∈ powersetIn V (cells V X), Good V X U A K ζ T := by
  have hX := S.index_mem
  have hω := omega_mem (M := V)
  have h0 := empty_mem V
  have h1 := omega_subset_aleph1In (M := V) ZFSet.omega_zero
  have hv : (∅ : ZFSet.{u}) ∈ b3FinSubsetsIn V X :=
    (mem_finSubsetsIn_iff hX).mpr ⟨ZFSet.empty_subset _, by simp⟩
  obtain ⟨b, hb, -⟩ := exists_tuple hX hv (P := fun _ _ ↦ True) fun i hi ↦
    (ZFSet.notMem_empty _ hi).elim
  have hbV := trans (tuples_mem hX h0) hb
  obtain ⟨c1, c2⟩ := isFunc_const (B := ZFSet.omega) hb
  obtain ⟨c3, c4⟩ := isFunc_const (B := ZFSet.omega) h1
  obtain ⟨T, hT, h, -⟩ := S.exists_good hK.elem.1 Z hv (ZFSet.empty_subset _) hω isInfinite_omega
    (fun _ h ↦ h) (prod_mem hω (singleton_mem hbV)) c1 (prod_mem hω (singleton_mem h0)) c3
      fun k hk ↦ by
    rw [c2 k hk, c4 k hk]
    exact ⟨tuple_mem_model hK hX hXK (ZFSet.empty_subset _) hb fun i hi ↦
      (ZFSet.notMem_empty _ hi).elim, (Z.lim k hk).1, (meets_iff hX hv hb).mpr fun i hi ↦
        (ZFSet.notMem_empty _ hi).elim⟩
  exact ⟨T, hT, h⟩

end Tame

end TopologyByExample.Forcing.SpacePromise
