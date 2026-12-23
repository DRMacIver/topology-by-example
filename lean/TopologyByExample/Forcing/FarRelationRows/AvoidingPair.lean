/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Preserved
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.CoherentTree.Truth
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Iteration.FiniteSupport
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinFree.Catch
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive

/-!
# Two disjoint sets of indices which cannot be separated

Let `r` be a sequence of length `ω₁` of sets of natural numbers. Under the continuum hypothesis
there are a set `A` of countable ordinals and a sequence `w` of countable ordinals outside `A` such
that, if countably many sets of naturals meet every set of `r` with index `w ξ`, then all of them
meet one of the sets of `r` with index in `A` (`exists_avoiding_pair`).

If the sets of `r` code the initial segments of the terms of an injective sequence of reals, then
the set of these reals is not a `Q`-set (`not_isQSetIn_of_catches`): the reals with index in `A` do
not form a relative `F_σ` set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel IndexedRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The successor of a countable ordinal is a countable ordinal. -/
private theorem succ_mem {β : ZFSet.{u}} (hβ : β ∈ aleph1In V) : insert β β ∈ aleph1In V :=
  (isLimitOrdinal_aleph1In (M := V)).2.2 β hβ

private theorem succ_mem_of {x y z : ZFSet.{u}} (hz : z ∈ aleph1In V) (hxy : x ∈ y)
    (hyz : y ∈ z) : insert x x ∈ z := by
  have ho := isOrdinal_aleph1In (M := V)
  have hyo := (ho.mem hz).mem hyz
  have hx := ho.isTransitive.mem_trans hxy (ho.isTransitive.mem_trans hyz hz)
  rcases (ho.mem (succ_mem hx)).mem_trichotomous hyo with h | h | h
  · exact (ho.mem hz).isTransitive.mem_trans h hyz
  · exact h.symm ▸ hyz
  · rcases ZFSet.mem_insert_iff.mp h with h | h
    · exact (ZFSet.mem_irrefl _ (h ▸ hxy)).elim
    · exact (ZFSet.mem_asymm h hxy).elim

/-- Under the continuum hypothesis there are a set `A` and a sequence `w` outside `A`, such that
`w` meets each uncountable set of the indices of the sets which are disjoint from a set of natural
numbers. -/
theorem exists_avoiding (hCH : CHIn V) {r : ZFSet.{u}} (hr : r ∈ V) :
    ∃ A ∈ V, A ⊆ aleph1In V ∧ (∀ β ∈ aleph1In V, ∃ a ∈ A, β ∈ a) ∧
      ∃ w ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) w ∧
        (∀ ξ a, ZFSet.pair ξ a ∈ w → a ∉ A) ∧
        ∀ C ∈ V, C ⊆ ZFSet.omega → (∀ β ∈ aleph1In V, ∃ ζ ∈ aleph1In V, β ∈ ζ ∧
          ∀ i ∈ C, ZFSet.pair ζ i ∉ r) →
            ∃ ξ a, ZFSet.pair ξ a ∈ w ∧ ∀ i ∈ C, ZFSet.pair a i ∉ r := by
  have hω := omega_mem (M := V)
  have h1 := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hP := powersetIn_mem hω
  obtain ⟨ι, hι, hιi⟩ := hCH
  let U (C : ZFSet.{u}) : Prop := ∀ β ∈ aleph1In V, ∃ ζ ∈ aleph1In V, β ∈ ζ ∧
    ∀ i ∈ C, ZFSet.pair ζ i ∉ r
  let Step (ξ f y : ZFSet.{u}) : Prop :=
    (∀ η ∈ ξ, ∀ z ∈ aleph1In V, ZFSet.pair η z ∈ f →
      ∀ s ∈ aleph1In V, s = insert z z → s ∈ y) ∧
    ∀ C ∈ powersetIn V ZFSet.omega, ZFSet.pair C ξ ∈ ι → U C → ∀ i ∈ C, ZFSet.pair y i ∉ r
  have hStep : Definable3 V Step := by
    have h : DefinablePred V fun ρ : ℕ → ZFSet.{u} ↦ Step (ρ 0) (ρ 1) (ρ 2) := by
      unfold Step U
      zfdef
    exact h
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨w, hw, hws⟩ := exists_ord_seq_of_step h1 ho h1 h0 hStep fun ξ hξ f hf hff _ ↦ by
    have hfi := isFunction_of_isFunc hff
    have hξV := trans h1 hξ
    obtain ⟨β, hβ, hb⟩ := exists_countable_bound hξV (isCountableIn_of_mem_aleph1In hξ)
      (R := fun η z ↦ ZFSet.pair η z ∈ f) (by zfdef) fun η hη ↦
        ⟨_, apply_mem_codomain hff hη, pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hη)⟩
    have hb' {y : ZFSet.{u}} (hy : y ∈ aleph1In V) (hβy : β ∈ y) : ∀ η ∈ ξ, ∀ z ∈ aleph1In V,
        ZFSet.pair η z ∈ f → ∀ s ∈ aleph1In V, s = insert z z → s ∈ y := by
      rintro η hη z - hz _ - rfl
      obtain ⟨z', hz', h⟩ := hb η hη
      obtain rfl := hfi.2 _ _ _ hz h
      exact succ_mem_of hy hz' hβy
    by_cases h : ∃ C ∈ powersetIn V ZFSet.omega, ZFSet.pair C ξ ∈ ι ∧ U C
    · obtain ⟨C, hC, hCξ, hu⟩ := h
      obtain ⟨ζ, hζ, hβζ, hζC⟩ := hu β hβ
      refine ⟨ζ, hζ, hb' hζ hβζ, fun C' hC' hC'ξ _ ↦ ?_⟩
      rwa [← hιi.2 C hC C' hC' ξ hξ hCξ hC'ξ]
    · exact ⟨_, succ_mem hβ, hb' (succ_mem hβ) (ZFSet.mem_insert _ _),
        fun C hC hCξ hu ↦ (h ⟨C, hC, hCξ, hu⟩).elim⟩
  obtain ⟨hwV, hwf⟩ := (mem_funsIn h1 h1).mp hw
  have hwi := isFunction_of_isFunc hwf
  have hpair {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In V) : ZFSet.pair ξ (apply w ξ) ∈ w :=
    pair_apply_mem hwi ((dom_eq_of_isFunc hwf).symm ▸ hξ)
  have hinc {η ξ a b : ZFSet.{u}} (hηξ : η ∈ ξ) (ha : ZFSet.pair η a ∈ w)
      (hb : ZFSet.pair ξ b ∈ w) : insert a a ∈ b := by
    have hξ := (ZFSet.pair_mem_prod.mp (hwf.1 hb)).1
    have hh := ZFSet.pair_mem_prod.mp (hwf.1 ha)
    obtain rfl := hwi.2 _ _ _ hb (hpair hξ)
    exact (hws ξ hξ).1 η hηξ a hh.2 (mem_restrict.mpr ⟨ha, η, hηξ, a, rfl⟩) _
      (succ_mem hh.2) rfl
  have hle : ∀ ξ : ZFSet.{u}, ∀ a, ZFSet.pair ξ a ∈ w → ξ ⊆ a := by
    intro ξ
    induction ξ using ZFSet.inductionOn with | _ ξ ih
    intro a ha η hη
    have hh := ZFSet.pair_mem_prod.mp (hwf.1 ha)
    have hη1 := ho.isTransitive.mem_trans hη hh.1
    have hsub := ih η hη _ (hpair hη1)
    have hmem := hinc hη (hpair hη1) ha
    have hbo := ho.mem (apply_mem_codomain hwf hη1)
    refine (ho.mem hh.2).isTransitive.mem_trans ?_ hmem
    rcases (ho.mem hη1).mem_trichotomous hbo with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert_iff.mpr (.inl h)
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  let A := ZFSet.sep (fun a ↦ ∃ ξ ∈ aleph1In V, ∃ z ∈ aleph1In V, ZFSet.pair ξ z ∈ w ∧
    a = insert z z) (aleph1In V)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) h1
  refine ⟨A, hA, ZFSet.sep_subset, fun β hβ ↦ ?_, w, hwV, hwf, fun ξ a ha haA ↦ ?_,
    fun C hC hCω hu ↦ ?_⟩
  · have hz := apply_mem_codomain hwf hβ
    refine ⟨_, ZFSet.mem_sep.mpr ⟨succ_mem hz, β, hβ, _, hz, hpair hβ, rfl⟩, ?_⟩
    have hsub := hle β _ (hpair hβ)
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hz) with h | h | h
    · exact ZFSet.mem_insert_of_mem _ h
    · exact ZFSet.mem_insert_iff.mpr (.inl h)
    · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  · obtain ⟨-, η, hη, z, -, hz, rfl⟩ := ZFSet.mem_sep.mp haA
    have hξ := (ZFSet.pair_mem_prod.mp (hwf.1 ha)).1
    rcases (ho.mem hη).mem_trichotomous (ho.mem hξ) with h | h | h
    · exact ZFSet.mem_irrefl _ (hinc h hz ha)
    · subst h
      have he := hwi.2 _ _ _ hz ha
      have hmem := ZFSet.mem_insert z z
      rw [← he] at hmem
      exact ZFSet.mem_irrefl z hmem
    · have h' := hinc h ha hz
      exact ZFSet.mem_asymm (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert z z)) h'
  · have hCP := (mem_powersetIn hω).mpr ⟨hC, hCω⟩
    obtain ⟨ξ, hξ, -⟩ := hιi.1.2 C hCP
    have hξ1 := (ZFSet.pair_mem_prod.mp (hιi.1.1 hξ)).2
    exact ⟨ξ, _, hpair hξ1, (hws ξ hξ1).2 C hCP hξ hu⟩

/-- The sets of the sequence `r` with indices `w ξ`. -/
def rowsAlong (W r w : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ξ i ↦ ∃ a ∈ W, ZFSet.pair ξ a ∈ w ∧ ZFSet.pair a i ∈ r) W ZFSet.omega

/-- The family of the sets of the sequence `r` with index in `A`. -/
def rowsIn (V : Set ZFSet.{u}) [TransitiveModel V] (r A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun b ↦ ∃ a ∈ A, ∀ i ∈ ZFSet.omega, i ∈ b ↔ ZFSet.pair a i ∈ r)
    (powersetIn V ZFSet.omega)

/-- A number is in the row `ξ` if it is in the set with index `w ξ`. -/
theorem mem_rowsAlong {W r w ξ i : ZFSet.{u}} : ZFSet.pair ξ i ∈ rowsAlong W r w ↔
    ξ ∈ W ∧ i ∈ ZFSet.omega ∧ ∃ a ∈ W, ZFSet.pair ξ a ∈ w ∧ ZFSet.pair a i ∈ r := by
  rw [rowsAlong, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨m', hm, i', hi, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hm, hi, h⟩
  · exact fun ⟨hm, hi, h⟩ ↦ ⟨ξ, hm, i, hi, rfl, h⟩

/-- The relation of the rows belongs to the model. -/
theorem rowsAlong_mem {W r w : ZFSet.{u}} (hW : W ∈ V) (hr : r ∈ V) (hw : w ∈ V) :
    rowsAlong W r w ∈ V :=
  pairSep_mem (by zfdef) hW omega_mem

/-- The family of sets belongs to the model. -/
theorem rowsIn_mem {r A : ZFSet.{u}} (hr : r ∈ V) (hA : A ∈ V) : rowsIn V r A ∈ V :=
  sep_mem_of_definable (by have := omega_mem (M := V); zfdef) (powersetIn_mem omega_mem)

/-- **Two sets of indices which cannot be separated.** -/
theorem exists_avoiding_pair (hCH : CHIn V) {r : ZFSet.{u}} (hr : r ∈ V) :
    ∃ A ∈ V, A ⊆ aleph1In V ∧ ∃ w ∈ V, ZFSet.IsFunc (aleph1In V) (aleph1In V) w ∧
      (∀ ξ a, ZFSet.pair ξ a ∈ w → a ∉ A) ∧
      CatchesRows V ZFSet.omega (aleph1In V) (rowsAlong (aleph1In V) r w) (rowsIn V r A) := by
  obtain ⟨A, hA, hAW, hAu, w, hw, hwf, hwA, h⟩ := exists_avoiding hCH hr
  have hω := omega_mem (M := V)
  refine ⟨A, hA, hAW, w, hw, hwf, hwA, fun D hD hS ↦ ?_⟩
  by_contra! hno
  have hR : Definable2 V fun n a ↦ ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ D → ZFSet.pair a i ∉ r := by
    zfdef
  obtain ⟨n, hn, hu⟩ := exists_unbounded_piece hω isCountableIn_omega hA hR hAu hAW
    fun a ha ↦ by
      by_contra! hc
      have haV := trans hA ha
      refine hno (ZFSet.sep (fun i ↦ ZFSet.pair a i ∈ r) ZFSet.omega) (ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hω).mpr ⟨sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset⟩, a, ha,
          fun i hi ↦ by rw [ZFSet.mem_sep]; exact and_iff_right hi⟩) fun n hn ↦ ?_
      obtain ⟨i, hi, h1, h2⟩ := hc n hn
      exact ⟨i, hi, h1, ZFSet.mem_sep.mpr ⟨hi, h2⟩⟩
  have hnV := trans hω hn
  obtain ⟨ξ, a, ha, hC⟩ := h (ZFSet.sep (fun i ↦ ZFSet.pair n i ∈ D) ZFSet.omega)
    (sep_mem_of_definable (by zfdef) hω) ZFSet.sep_subset fun β hβ ↦ by
      obtain ⟨ζ, hζ, h1, h2⟩ := hu β hβ
      exact ⟨ζ, hAW hζ, h2, fun i hi ↦ h1 i (ZFSet.mem_sep.mp hi).1 (ZFSet.mem_sep.mp hi).2⟩
  obtain ⟨i, hi, he, hiD⟩ := hS n hn ξ (ZFSet.pair_mem_prod.mp (hwf.1 ha)).1
  obtain ⟨-, -, a', -, ha', har⟩ := mem_rowsAlong.mp he
  obtain rfl := (isFunction_of_isFunc hwf).2 _ _ _ ha ha'
  exact hC i (ZFSet.mem_sep.mpr ⟨hi, hiD⟩) har

/-! ### Reals -/

/-- The codes of the initial segments of the terms of a sequence of reals. -/
def segmentCodes (W c x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun ζ i ↦ ∃ y ∈ ran x, ZFSet.pair ζ y ∈ x ∧
    ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ t ⊆ y) W ZFSet.omega

/-- A number is in the set with index `ζ` if it codes an initial segment of the term `ζ`. -/
theorem mem_segmentCodes {W c x ζ i : ZFSet.{u}} : ZFSet.pair ζ i ∈ segmentCodes W c x ↔
    ζ ∈ W ∧ i ∈ ZFSet.omega ∧ ∃ y, ZFSet.pair ζ y ∈ x ∧
      ∃ t ∈ rndBinSeqs, ZFSet.pair t i ∈ c ∧ t ⊆ y := by
  rw [segmentCodes, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨m', hm, i', hi, he, y, -, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hm, hi, y, h⟩
  · exact fun ⟨hm, hi, y, h, h'⟩ ↦ ⟨ζ, hm, i, hi, rfl, y, mem_ran.mpr ⟨ζ, h⟩, h, h'⟩

/-- The relation of the codes belongs to the model. -/
theorem segmentCodes_mem {W c x : ZFSet.{u}} (hW : W ∈ V) (hc : c ∈ V) (hx : x ∈ V) :
    segmentCodes W c x ∈ V := by
  have hr := ran_mem hx
  have hB := rndBinSeqs_mem (M := V)
  exact pairSep_mem (by zfdef) hW omega_mem

/-- **A set of reals which is not a `Q`-set.** Let `x` be an injective sequence of reals, `A` a set
of indices, and `w` a sequence of indices outside `A`. If any countably many sets of codes which
meet the traces of all reals with index `w ξ` also meet the trace of one real with index in `A`,
then the set of terms of `x` is not a `Q`-set. -/
theorem not_isQSetIn_of_catches {c x X A w F : ZFSet.{u}} (hc : c ∈ V)
    (hci : IsInjection rndBinSeqs ZFSet.omega c) (hx : x ∈ V)
    (hxi : IsInjection (aleph1In V) X x) (hA : A ∈ V) (hAW : A ⊆ aleph1In V)
    (hwf : ZFSet.IsFunc (aleph1In V) (aleph1In V) w) (hwA : ∀ ξ a, ZFSet.pair ξ a ∈ w → a ∉ A)
    (hF : ∀ b ∈ F, ∃ a ∈ A, ∀ i ∈ ZFSet.omega,
      i ∈ b ↔ ZFSet.pair a i ∈ segmentCodes (aleph1In V) c x)
    (h : CatchesRows V ZFSet.omega (aleph1In V)
      (rowsAlong (aleph1In V) (segmentCodes (aleph1In V) c x) w) F) : ¬ IsQSetIn V X := by
  rintro ⟨-, hQ⟩
  have hω := omega_mem (M := V)
  have hB := rndBinSeqs_mem (M := V)
  have hxf := isFunction_of_isFunc hxi.1
  have hX {ξ y : ZFSet.{u}} (h : ZFSet.pair ξ y ∈ x) := ZFSet.pair_mem_prod.mp (hxi.1.1 h)
  obtain ⟨ℱ, hℱ, ⟨g, hg, hgi⟩, hAℱ⟩ := hQ (ZFSet.sep (fun y ↦ ∃ ξ ∈ A, ZFSet.pair ξ y ∈ x) (ran x))
    (sep_mem_of_definable (by zfdef) (ran_mem hx)) fun y hy ↦ by
      obtain ⟨ξ, hξ⟩ := mem_ran.mp (ZFSet.mem_sep.mp hy).1
      exact (hX hξ).2
  have hmem {ξ y : ZFSet.{u}} (hξ : ZFSet.pair ξ y ∈ x) :
      ξ ∈ A ↔ ∃ T ∈ ℱ, InTreeBody y T := by
    rw [← hAℱ y (hX hξ).2, ZFSet.mem_sep]
    refine ⟨fun h ↦ ⟨mem_ran.mpr ⟨ξ, hξ⟩, ξ, h, hξ⟩, ?_⟩
    rintro ⟨-, ζ, hζ, hζy⟩
    exact hxi.2 ζ (hX hζy).1 ξ (hX hξ).1 y (hX hξ).2 hζy hξ ▸ hζ
  let D := ZFSet.pairSep (fun n i ↦ ∀ T ∈ ℱ, ZFSet.pair T n ∈ g → ∀ t ∈ rndBinSeqs,
    ZFSet.pair t i ∈ c → t ∉ T) ZFSet.omega ZFSet.omega
  have hD : D ∈ V := pairSep_mem (by zfdef) hω hω
  obtain ⟨b, hb, hbD⟩ := h D hD fun n hn ξ hξ ↦ by
    have ha := pair_apply_mem (isFunction_of_isFunc hwf) ((dom_eq_of_isFunc hwf).symm ▸ hξ)
    have ha1 := apply_mem_codomain hwf hξ
    obtain ⟨y, hy, -⟩ := hxi.1.2 _ ha1
    obtain ⟨t, ht, hty, htT⟩ : ∃ t ∈ rndBinSeqs, t ⊆ y ∧
        ∀ T ∈ ℱ, ZFSet.pair T n ∈ g → t ∉ T := by
      by_cases hT : ∃ T ∈ ℱ, ZFSet.pair T n ∈ g
      · obtain ⟨T, hT, hTn⟩ := hT
        have hnot : ¬ InTreeBody y T := fun h ↦ hwA _ _ ha ((hmem hy).mpr ⟨T, hT, h⟩)
        unfold InTreeBody at hnot
        push Not at hnot
        obtain ⟨t, ht, hty, htT⟩ := hnot
        exact ⟨t, ht, hty, fun T' hT' hT'n ↦ hgi.2 T hT T' hT' n hn hTn hT'n ▸ htT⟩
      · exact ⟨∅, empty_mem_rndBinSeqs, ZFSet.empty_subset _, fun T h1 h2 ↦ (hT ⟨T, h1, h2⟩).elim⟩
    obtain ⟨i, hti, -⟩ := hci.1.2 t ht
    have hi := (ZFSet.pair_mem_prod.mp (hci.1.1 hti)).2
    refine ⟨i, hi, mem_rowsAlong.mpr ⟨hξ, hi, _, ha1, ha, mem_segmentCodes.mpr
      ⟨ha1, hi, y, hy, t, ht, hti, hty⟩⟩, ZFSet.mem_pairSep.mpr ⟨n, hn, i, hi, rfl,
        fun T hT hTn t' ht' ht'i ↦ ?_⟩⟩
    rw [hci.2 t' ht' t ht i hi ht'i hti]
    exact htT T hT hTn
  obtain ⟨a, ha, hab⟩ := hF b hb
  obtain ⟨y, hy, -⟩ := hxi.1.2 a (hAW ha)
  obtain ⟨T, hT, hyT⟩ := (hmem hy).mp ha
  obtain ⟨n, hTn, -⟩ := hgi.1.2 T hT
  obtain ⟨i, hi, hiD, hib⟩ := hbD n (ZFSet.pair_mem_prod.mp (hgi.1.1 hTn)).2
  obtain ⟨-, -, y', hy', t, ht, hti, hty⟩ := mem_segmentCodes.mp ((hab i hi).mp hib)
  obtain rfl := hxf.2 _ _ _ hy hy'
  obtain ⟨n', -, i', -, he, h⟩ := ZFSet.mem_pairSep.mp hiD
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h T hT hTn t ht hti (hyT t ht hty)

end TopologyByExample.Forcing.FarRelationRows
