/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.CountableTightness5.Hull
public import TopologyByExample.Wip.CountableTightness4.Maximal
import TopologyByExample.Forcing.FarRelationRows.Setting
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Wip.CountableTightness5.Separable

/-!
# All relevant spaces of a model

A space on `ω₁` with a base indexed by `ω₁` is coded by a set `i` of pairs `(γ, x)`, which says that
the point `x` belongs to the basic set `γ`. The code itself is the index of the space. So a single
table `codeTable V` contains all spaces, and different indices belong to different spaces.

A code is relevant for the ultrafilter `P` if the points of its space belong to a compact regular
family which is not left-separated, the space has an open cover without countable subcover, a single
function bounds each decreasing table of countable sets, and the space is sequentially compact or
compact for `P`. The family `relevantCodes V P` of all relevant codes satisfies the conditions of
`Raw`, and the finite products of its spaces have countable local pi-bases. So under the continuum
hypothesis there are closed sequences and a maximal safe subfamily which satisfies the conditions of
`Relevant`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.SpacePromise

open TransitiveModel TreePoset PPointLimit
open IndependentSplitting (IsUltrafilterIn)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U Y P H : ZFSet.{u}}
variable {e i x y z β γ : ZFSet.{u}}

/-- The set of all codes of spaces. -/
def codes (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  powersetIn V (ZFSet.prod (aleph1In V) (aleph1In V))

/-- The table of all coded spaces. -/
def codeTable (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun e ↦ ∃ i ∈ codes V, ∃ c ∈ i, e = ZFSet.pair i c)
    (ZFSet.prod (codes V) (ZFSet.prod (aleph1In V) (aleph1In V)))

theorem codes_mem : codes V ∈ V := powersetIn_mem (prod_mem aleph1In_mem aleph1In_mem)

theorem mem_codes : i ∈ codes V ↔ i ∈ V ∧ i ⊆ ZFSet.prod (aleph1In V) (aleph1In V) :=
  mem_powersetIn (prod_mem aleph1In_mem aleph1In_mem)

theorem codeTable_mem : codeTable V ∈ V := by
  have h := codes_mem (V := V)
  have h1 := prod_mem (aleph1In_mem (M := V)) aleph1In_mem
  exact sep_mem_of_definable (by zfdef) (prod_mem h h1)

/-- The basic sets of a coded space. -/
theorem at_codeTable (hi : i ∈ codes V) : At (codeTable V) i γ x ↔ ZFSet.pair γ x ∈ i := by
  constructor
  · intro h
    obtain ⟨-, i', -, c, hc, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hc
  · exact fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, (mem_codes.mp hi).2 h⟩,
      i, hi, _, h, rfl⟩

/-- The points of the space with index `i` belong to the compact regular family `Y`, which is not
left-separated. -/
structure HullAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i Y : ZFSet.{u}) : Prop where
  regular : RegularFamilyIn (aleph1In V) Y
  compact : CompactFamilyIn V (aleph1In V) ZFSet.omega Y
  separable : ¬ LeftSeparatedIn V (aleph1In V) Y
  trace_mem : ∀ x ∈ aleph1In V, trace V U i x ∈ Y

/-- Points of the space with index `i` are closed. -/
def SeparateAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i : ZFSet.{u}) : Prop :=
  ∀ x ∈ aleph1In V, ∀ y ∈ aleph1In V, x ≠ y → ∃ γ ∈ aleph1In V, At U i γ x ∧ ¬ At U i γ y

/-- In the space with index `i` a single function serves for all basic open sets. -/
def BoundedAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i : ZFSet.{u}) : Prop :=
  ∀ D ∈ V, D ⊆ ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega (aleph1In V)) →
    IsCountableIn V D → (∀ k ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ m, ∀ x ∈ aleph1In V,
      ZFSet.pair k (ZFSet.pair m x) ∈ D → ZFSet.pair k (ZFSet.pair j x) ∈ D) →
    ∃ r ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega r ∧ ∀ γ ∈ aleph1In V, ∃ n ∈ ZFSet.omega,
      ∀ k ∈ ZFSet.omega, n ∈ k → (∃ j ∈ ZFSet.omega, ∀ x ∈ aleph1In V,
        ZFSet.pair k (ZFSet.pair j x) ∈ D → At U i γ x) →
          ∀ x ∈ aleph1In V, ZFSet.pair k (ZFSet.pair (apply r k) x) ∈ D → At U i γ x

/-- Some open cover of the space with index `i` has no countable subcover. -/
def UncoveredAt (V : Set ZFSet.{u}) [TransitiveModel V] (U i : ZFSet.{u}) : Prop :=
  ∃ J ∈ V, J ⊆ aleph1In V ∧ (∀ x ∈ aleph1In V, ∃ γ ∈ J, At U i γ x) ∧
    ∀ c ∈ ctbl V (aleph1In V), c ⊆ J → ∃ x ∈ aleph1In V, ∀ γ ∈ c, ¬ At U i γ x

/-- The space with code `i` is relevant for the ultrafilter `P`. -/
structure RelevantCode (V : Set ZFSet.{u}) [TransitiveModel V] (P i : ZFSet.{u}) : Prop where
  hull : ∃ Y ∈ V, HullAt V (codeTable V) i Y
  separate : SeparateAt V (codeTable V) i
  bounded : BoundedAt V (codeTable V) i
  uncovered : UncoveredAt V (codeTable V) i
  limits : SequentialAt V (codeTable V) i ∨ LimitsAt V (codeTable V) P i

/-- The set of all relevant codes. -/
def relevantCodes (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (RelevantCode V P) (codes V)

/-- The codes of spaces which are not sequentially compact. -/
def limitCodes (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ¬ SequentialAt V (codeTable V) i) (codes V)

section Definability

/-- The value of a function is a definable term. -/
theorem definable_apply_two : Definable3 V fun y f a : ZFSet.{u} ↦ y = apply f a := by
  have h : Definable3 V fun y f a : ZFSet.{u} ↦
      ∀ z ∈ V, z ∈ y ↔ ∃ b ∈ V, ZFSet.pair a b ∈ f ∧ z ∈ b := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  have hm (z : ZFSet.{u}) : z ∈ apply (ρ 1) (ρ 2) ↔ ∃ b ∈ V, ZFSet.pair (ρ 2) b ∈ ρ 1 ∧ z ∈ b := by
    simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    constructor
    · rintro ⟨b, ⟨hb, h1⟩, h2⟩
      exact ⟨b, trans (ran_mem (hρ 1)) hb, h1, h2⟩
    · rintro ⟨b, -, h1, h2⟩
      exact ⟨b, ⟨mem_ran.mpr ⟨_, h1⟩, h1⟩, h2⟩
  constructor
  · intro h
    ext z
    rw [hm]
    exact ⟨fun hz ↦ (h z (trans (hρ 0) hz)).mp hz, fun hz ↦
      let ⟨b, hb, h1, h2⟩ := hz
      (h z (trans hb h2)).mpr ⟨b, hb, h1, h2⟩⟩
  · intro h z _
    rw [h, hm]

theorem defTerm_apply_two {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t)
    (hs : DefTerm V s) : DefTerm V fun ρ ↦ apply (t ρ) (s ρ) :=
  .app2 definable_apply_two (fun _ h _ h' ↦ apply_mem h h') ht hs

theorem definable_leftSeparatedIn : Definable2 V (LeftSeparatedIn V) := by
  unfold LeftSeparatedIn
  zfdef

theorem definable_compactFamilyIn : Definable1 V (CompactFamilyIn V (aleph1In V) ZFSet.omega) := by
  have h1 := aleph1In_mem (M := V)
  unfold CompactFamilyIn
  zfdef [PartitionForcing.definable_hasInjectionIn]

variable (hU : U ∈ V)

include hU

theorem definable_hullAt : Definable2 V (HullAt V U) := by
  have h1 := aleph1In_mem (M := V)
  have h : Definable2 V fun i Y ↦ RegularFamilyIn (aleph1In V) Y ∧
      CompactFamilyIn V (aleph1In V) ZFSet.omega Y ∧ ¬ LeftSeparatedIn V (aleph1In V) Y ∧
      ∀ x ∈ aleph1In V, ∃ w ∈ Y, w ⊆ aleph1In V ∧
        ∀ γ ∈ aleph1In V, γ ∈ w ↔ ZFSet.pair i (ZFSet.pair γ x) ∈ U := by
    unfold RegularFamilyIn
    zfdef [definable_leftSeparatedIn, definable_compactFamilyIn]
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, fun x hx ↦ ?_⟩,
    fun h ↦ ⟨h.regular, h.compact, h.separable, fun x hx ↦ ⟨_, h.trace_mem x hx,
      ZFSet.sep_subset, fun γ hγ ↦ mem_trace.trans (and_iff_right hγ)⟩⟩⟩
  obtain ⟨w, hw, hw1, h⟩ := d x hx
  convert hw
  ext γ
  exact mem_trace.trans ⟨fun ⟨h2, h3⟩ ↦ (h γ h2).mpr h3, fun h2 ↦ ⟨hw1 h2, (h γ (hw1 h2)).mp h2⟩⟩

theorem definable_separateAt : Definable1 V (SeparateAt V U) := by
  have h1 := aleph1In_mem (M := V)
  unfold SeparateAt At
  zfdef

theorem definable_boundedAt : Definable1 V (BoundedAt V U) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := prod_mem (omega_mem (M := V)) (prod_mem (omega_mem (M := V)) h1)
  unfold BoundedAt At
  zfdef [definable1_isCountableIn]
  exact defTerm_apply_two (.var _) (.var _)

theorem definable_uncoveredAt : Definable1 V (UncoveredAt V U) := by
  have h1 := aleph1In_mem (M := V)
  have h2 := ctbl_mem h1
  unfold UncoveredAt At
  zfdef

theorem definable_sequentialAt : Definable1 V (SequentialAt V U) := by
  have h1 := aleph1In_mem (M := V)
  unfold SequentialAt ConvAt IsInfiniteSubOmega At
  zfdef
  exact defTerm_apply_two (.var _) (.var _)

theorem definable_limitsAt : Definable2 V (LimitsAt V U) := by
  have h1 := aleph1In_mem (M := V)
  have h : Definable2 V fun P i ↦ ∀ s ∈ V, ZFSet.IsFunc ZFSet.omega (aleph1In V) s →
      ∃ x ∈ aleph1In V, ∀ γ ∈ aleph1In V, ZFSet.pair i (ZFSet.pair γ x) ∈ U →
        ∃ b ∈ P, ∀ k ∈ V, k ∈ b ↔ k ∈ ZFSet.omega ∧
          ZFSet.pair i (ZFSet.pair γ (apply s k)) ∈ U := by
    zfdef
    exact defTerm_apply_two (.var _) (.var _)
  refine h.of_iff fun ρ hρ ↦ forall₂_congr fun s _ ↦ imp_congr_right fun _ ↦
    exists_congr fun x ↦ and_congr_right fun _ ↦ forall₂_congr fun γ _ ↦ imp_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨b, hb, h⟩
    convert hb
    ext k
    rw [ZFSet.mem_sep]
    exact ⟨fun hk ↦ (h k (trans omega_mem hk.1)).mpr hk,
      fun hk ↦ (h k (trans (trans (hρ 0) hb) hk)).mp hk⟩
  · exact fun h ↦ ⟨_, h, fun k _ ↦ ZFSet.mem_sep⟩

end Definability

/-- Being a relevant code is a definable property of the ultrafilter and the code. -/
theorem definable_relevantCode : Definable2 V (RelevantCode V) := by
  have hU := codeTable_mem (V := V)
  have h : Definable2 V fun P i ↦ (∃ Y ∈ V, HullAt V (codeTable V) i Y) ∧
      SeparateAt V (codeTable V) i ∧ BoundedAt V (codeTable V) i ∧
      UncoveredAt V (codeTable V) i ∧
      (SequentialAt V (codeTable V) i ∨ LimitsAt V (codeTable V) P i) := by
    zfdef [definable_hullAt hU, definable_separateAt hU, definable_boundedAt hU,
      definable_uncoveredAt hU, definable_sequentialAt hU, definable_limitsAt hU]
  exact h.of_iff fun ρ _ ↦ ⟨fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩,
    fun ⟨a, b, c, d, e⟩ ↦ ⟨a, b, c, d, e⟩⟩

theorem relevantCodes_mem (hP : P ∈ V) : relevantCodes V P ∈ V := by
  refine sep_mem_of_definable ?_ codes_mem
  zfdef [definable_relevantCode]

theorem mem_relevantCodes : i ∈ relevantCodes V P ↔ i ∈ codes V ∧ RelevantCode V P i :=
  ZFSet.mem_sep

/-- **The compact families of all relevant spaces.** They are given by one table in the model. -/
theorem exists_hulls (hP : P ∈ V) : ∃ H, Hulls V (relevantCodes V P) (codeTable V) H := by
  have h1 := aleph1In_mem (M := V)
  have hX := relevantCodes_mem hP
  have hPP := powersetIn_mem (powersetIn_mem h1)
  obtain ⟨h, hh, hhf, hhY⟩ := exists_selector_of_definable hX hPP
    (definable_hullAt codeTable_mem) fun i hi ↦ by
      obtain ⟨Y, hY, h⟩ := (mem_relevantCodes.mp hi).2.hull
      exact ⟨Y, (mem_powersetIn (powersetIn_mem h1)).mpr ⟨hY, fun w hw ↦
        (mem_powersetIn h1).mpr ⟨trans hY hw, (h.regular.1 w hw).1⟩⟩, h⟩
  let H := ZFSet.sep (fun e ↦ ∃ i ∈ relevantCodes V P, ∃ Y ∈ powersetIn V (powersetIn V
    (aleph1In V)), ZFSet.pair i Y ∈ h ∧ ∃ w ∈ Y, e = ZFSet.pair i w)
      (ZFSet.prod (relevantCodes V P) (powersetIn V (aleph1In V)))
  have hH : H ∈ V := sep_mem_of_definable (by zfdef) (prod_mem hX (powersetIn_mem h1))
  have hY {i} (hi : i ∈ relevantCodes V P) : hull H i = apply h i := by
    have hv := apply_mem_codomain hhf hi
    ext w
    refine mem_hull.trans ⟨fun hw ↦ ?_, fun hw ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hi, ((mem_powersetIn (powersetIn_mem h1)).mp hv).2 hw⟩, i, hi, _, hv, mem_of_func hhf hi,
        w, hw, rfl⟩⟩
    obtain ⟨-, i', -, Y, -, hY, w', hw', he⟩ := ZFSet.mem_sep.mp hw
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ((pair_mem_func hhf).mp hY).2 ▸ hw'
  exact ⟨H, hH, fun i hi ↦ hY hi ▸ (hhY i hi).regular, fun i hi ↦ hY hi ▸ (hhY i hi).compact,
    fun i hi ↦ hY hi ▸ (hhY i hi).separable, fun i hi ↦ hY hi ▸ (hhY i hi).trace_mem⟩

/-- **All relevant spaces.** They satisfy the conditions of `Raw`. -/
theorem raw_relevantCodes (hP : IsUltrafilterIn V P) :
    Raw V (relevantCodes V P) (codeTable V) (limitCodes V) := by
  have h1 := aleph1In_mem (M := V)
  have hX := relevantCodes_mem hP.mem
  obtain ⟨H, K⟩ := exists_hulls hP.mem
  have hc {i} (hi : i ∈ relevantCodes V P) := (mem_relevantCodes.mp hi).1
  have hr {i} (hi : i ∈ relevantCodes V P) := (mem_relevantCodes.mp hi).2
  have hC : Converge V (relevantCodes V P) (codeTable V) (limitCodes V) :=
    .of_ultrafilter hP (fun i hi hn ↦ by
      by_contra h
      exact hn (ZFSet.mem_sep.mpr ⟨hc hi, h⟩)) fun i hi hI ↦
        (hr hi).limits.resolve_left (ZFSet.mem_sep.mp hI).2
  refine { hC with
    index_mem := hX
    open_mem := codeTable_mem
    cover := fun i hi x hx ↦ ?_
    inter := fun i hi x hx γ hγ β hβ h h' ↦ ?_
    separate := fun i hi ↦ (hr hi).separate
    ext := fun i hi j hj h ↦ ?_
    regular := fun i hi x hx γ hγ h ↦ ?_
    separable := fun i hi L hL hLs ↦ ?_
    bounded := fun i hi ↦ (hr hi).bounded
    uncovered := fun i hi ↦ (hr hi).uncovered }
  · obtain ⟨γ, hγ, -⟩ := ((K.regular i hi).1 _ (K.trace_mem i hi x hx)).2
    exact ⟨γ, (mem_trace.mp hγ).1, (mem_trace.mp hγ).2⟩
  · obtain ⟨η, hη, h2⟩ := (K.regular i hi).2.1 _ (K.trace_mem i hi x hx) γ
      (mem_trace.mpr ⟨hγ, h⟩) β (mem_trace.mpr ⟨hβ, h'⟩)
    obtain ⟨hη, hηx⟩ := mem_trace.mp hη
    refine ⟨η, hη, hηx, fun y hy hyη ↦ ?_⟩
    obtain ⟨h3, h4⟩ := h2 _ (K.trace_mem i hi y hy) (mem_trace.mpr ⟨hη, hyη⟩)
    exact ⟨(mem_trace.mp h3).2, (mem_trace.mp h4).2⟩
  · have hij (γ) (hγ : γ ∈ aleph1In V) (x) (hx : x ∈ aleph1In V) :
        ZFSet.pair γ x ∈ i ↔ ZFSet.pair γ x ∈ j := by
      rw [← at_codeTable (hc hi), ← at_codeTable (hc hj), h γ hγ x hx]
    ext c
    constructor
    · intro hci
      obtain ⟨γ, hγ, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((mem_codes.mp (hc hi)).2 hci)
      exact (hij γ hγ x hx).mp hci
    · intro hci
      obtain ⟨γ, hγ, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((mem_codes.mp (hc hj)).2 hci)
      exact (hij γ hγ x hx).mpr hci
  · have T := K.tightBase hX
    obtain ⟨β, hβ, h2, h3⟩ := T.regular i hi x hx γ hγ h
    exact ⟨β, hβ, h2, fun y hy hn ↦ T.apart i hi β hβ γ hγ h3 y hy hn⟩
  · have hiV := trans hX hi
    exact exists_countable_dense codeTable_mem hiV (hull_mem K.mem hiV) (K.trace_mem i hi)
      (K.separable i hi) hL hLs

/-- Under the continuum hypothesis the finite products of relevant spaces have countable local
pi-bases. -/
theorem localPibase_relevantCodes (hCH : CHIn V) (hP : IsUltrafilterIn V P) :
    LocalPibase V (relevantCodes V P) (codeTable V) := by
  obtain ⟨A, S, -⟩ := (raw_relevantCodes hP).exists_closed hCH
  obtain ⟨H, K⟩ := exists_hulls hP.mem
  exact fun v hv L hL hLs _ t ht ↦ K.local_pibase S hv hL hLs ht

/-- **The poset for all relevant spaces.** Under the continuum hypothesis there are closed sequences
for all relevant spaces and a maximal safe subfamily which satisfies the conditions of
`Relevant`. -/
theorem exists_relevant_codes (hCH : CHIn V) (hP : IsUltrafilterIn V P) :
    ∃ A Y, Spaces V (relevantCodes V P) (codeTable V) A ∧
      Captures V (relevantCodes V P) (codeTable V) A ∧ Y ⊆ relevantCodes V P ∧
      Relevant V Y (codeTable V) A (limitCodes V) ∧
      ∀ i ∈ relevantCodes V P, i ∉ Y → ∃ v ∈ b3FinSubsetsIn V Y,
        ∃ w ∈ b3FinSubsetsIn V (relevantCodes V P),
          ¬ SafeOn V (relevantCodes V P) (codeTable V) A w ∧
          i ∈ w ∧ (∀ j ∈ v, j ∈ w) ∧ ∀ j ∈ w, j ∈ v ∨ j = i :=
  (raw_relevantCodes hP).exists_relevant hCH (localPibase_relevantCodes hCH hP)

end TopologyByExample.Forcing.SpacePromise
