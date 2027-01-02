/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.SmallClasses
public import Mathlib.Order.Filter.Cocardinal
public import Mathlib.Order.Filter.Ultrafilter.Basic
import all TopologyByExample.Theorems.FixedMore
import Mathlib.GroupTheory.Perm.ViaEmbedding

/-!
# An uncountable set with an ultrafilter of open sets

Let `p` be an ultrafilter that contains all sets with countable complement, and
let the nonempty open sets be the members of `p`. Any two nonempty open sets meet, and no countable
set is dense. A map without fixed points has a finite colouring that it changes at every point, and
one colour class belongs to `p`, so every autohomeomorphism has a fixed point. A permutation that
moves countably many points is a homeomorphism, which gives strong local homogeneity and a
homeomorphism of infinite order. Compact sets
are finite, so the homeomorphisms `y ↦ x ↦ z ↦ y` converge to the identity as `y` leaves every
finite set and `z` runs along `p`. The inverses send `x` to `y` and need not converge.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The underlying set of an ultrafilter `p`. The nonempty open sets are the members of `p`. -/
@[expose] def UltrafilterOpens {α : Type*} (_p : Ultrafilter α) : Type _ := α

namespace UltrafilterOpens

variable {α : Type*} {p : Ultrafilter α}

/-- The nonempty open sets are the members of the ultrafilter. -/
instance : TopologicalSpace (UltrafilterOpens p) where
  IsOpen U := Set.Nonempty U → U ∈ p
  isOpen_univ := fun _ ↦ univ_mem
  isOpen_inter _ _ hU hV h := inter_mem (hU h.left) (hV h.right)
  isOpen_sUnion S hS := by
    rintro ⟨x, U, hU, hx⟩
    exact mem_of_superset (hS U hU ⟨x, hx⟩) (subset_sUnion_of_mem hU)

/-- A set is open if it is empty or belongs to the ultrafilter. -/
theorem isOpen_iff {U : Set (UltrafilterOpens p)} : IsOpen U ↔ (U.Nonempty → U ∈ p) := Iff.rfl

/-- Any two nonempty open sets meet. -/
instance preirreducibleSpace : PreirreducibleSpace (UltrafilterOpens p) where
  isPreirreducible_univ U V hU hV := by
    rintro ⟨x, -, hx⟩ ⟨y, -, hy⟩
    obtain ⟨z, hz⟩ := Ultrafilter.nonempty_of_mem (inter_mem (hU ⟨x, hx⟩) (hV ⟨y, hy⟩))
    exact ⟨z, mem_univ _, hz⟩

/-- Every homeomorphism has a fixed point, since a map without fixed points has a finite
colouring that it changes at every point. -/
instance homeomorphismFixedPointProperty :
    HomeomorphismFixedPointProperty (UltrafilterOpens p) where
  out h := by
    by_contra! hf
    obtain ⟨c, hc⟩ := UltrafilterTopology.exists_coloring hf
    obtain ⟨i, hi⟩ : ∃ i, {x | c x = i} ∈ p := by
      obtain ⟨i, hi⟩ := (Ultrafilter.eventually_exists_iff (f := p)
        (P := fun i x ↦ c x = i)).mp (Eventually.of_forall fun x ↦ ⟨c x, rfl⟩)
      exact ⟨i, hi⟩
    have ho : IsOpen (h ⁻¹' {x | c x = i}) := (isOpen_iff.2 fun _ ↦ hi).preimage h.continuous
    obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem hi
    obtain ⟨y, hy, hy'⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem hi (ho ⟨h.symm x, (congrArg c (h.apply_symm_apply x)).trans hx⟩))
    exact hc y (Eq.trans hy' (Eq.symm hy))

section Cocountable

variable (hp : (p : Filter α) ≤ cocountable)
include hp

private theorem mem_of_countable {s : Set α} (h : s.Countable) : sᶜ ∈ p :=
  hp (mem_cocountable.2 (by rwa [compl_compl]))

/-- Countable sets are closed. -/
theorem isClosed_of_countable {s : Set (UltrafilterOpens p)} (h : s.Countable) : IsClosed s :=
  ⟨fun _ ↦ mem_of_countable hp h⟩

/-- Points are closed. -/
theorem t1Space : T1Space (UltrafilterOpens p) :=
  ⟨fun x ↦ isClosed_of_countable hp (countable_singleton x)⟩

private theorem isOpen_preimage {e : UltrafilterOpens p ≃ UltrafilterOpens p}
    {S : Set (UltrafilterOpens p)} (hS : S.Countable) (he : ∀ x, x ∉ S → e x = x)
    {U : Set (UltrafilterOpens p)} (hU : IsOpen U) : IsOpen (e ⁻¹' U) := by
  rintro ⟨x, hx⟩
  refine mem_of_superset (inter_mem (hU ⟨e x, hx⟩) (mem_of_countable hp hS)) ?_
  rintro y ⟨hy, hyS⟩
  change e y ∈ U
  rwa [he y hyS]

/-- A permutation that moves countably many points is a homeomorphism. -/
def homeo (e : UltrafilterOpens p ≃ UltrafilterOpens p) (S : Set (UltrafilterOpens p))
    (hS : S.Countable) (he : ∀ x, x ∉ S → e x = x) : UltrafilterOpens p ≃ₜ UltrafilterOpens p where
  toEquiv := e
  continuous_toFun := continuous_def.2 fun _ ↦ isOpen_preimage hp hS he
  continuous_invFun := continuous_def.2 fun _ ↦ isOpen_preimage hp (e := e.symm) hS fun x hx ↦ by
    rw [Equiv.symm_apply_eq, he x hx]

/-- The transposition of two points of an open set is supported in it. -/
theorem stronglyLocallyHomogeneousSpace :
    StronglyLocallyHomogeneousSpace (UltrafilterOpens p) where
  out x W hW hx := by
    classical
    refine ⟨W, hW, hx, Subset.rfl, fun a ha b hb ↦
      ⟨homeo hp (Equiv.swap a b) {a, b} (toFinite _).countable fun y hy ↦ ?_,
        Equiv.swap_apply_left a b, fun z hz ↦ ?_⟩⟩
    · simp only [mem_insert_iff, mem_singleton_iff, not_or] at hy
      exact Equiv.swap_apply_of_ne_of_ne hy.1 hy.2
    · exact Equiv.swap_apply_of_ne_of_ne (fun h ↦ hz (h ▸ ha)) fun h ↦ hz (h ▸ hb)

/-- Countable sets are closed and not the whole space. -/
theorem not_separableSpace : ¬SeparableSpace (UltrafilterOpens p) := by
  rintro ⟨D, hc, h⟩
  obtain ⟨y, hy⟩ := Ultrafilter.nonempty_of_mem (mem_of_countable hp hc)
  obtain ⟨z, hz, hz'⟩ := h.inter_open_nonempty Dᶜ (isClosed_of_countable hp hc).isOpen_compl ⟨y, hy⟩
  exact hz hz'

private theorem finite_of_isCompact {K : Set (UltrafilterOpens p)} (hK : IsCompact K) :
    K.Finite := by
  by_contra hi
  obtain ⟨J, hJK, hJc, hJ⟩ := Set.Infinite.exists_subset_countable_infinite hi
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun j : UltrafilterOpens p ↦ (J \ {j})ᶜ)
    (fun j ↦ (isClosed_of_countable hp (hJc.mono sdiff_subset)).isOpen_compl) fun x _ ↦
      mem_iUnion.2 ⟨x, fun h ↦ h.2 rfl⟩
  refine hJ (t.finite_toSet.subset fun j hj ↦ ?_)
  obtain ⟨i, hi, hji⟩ := mem_iUnion₂.1 (ht (hJK hj))
  have : j = i := by
    by_contra hne
    exact hji ⟨hj, hne⟩
  exact this ▸ hi

/-- Every compact set is finite. -/
theorem anticompactSpace : AnticompactSpace (UltrafilterOpens p) :=
  ⟨fun _ ↦ finite_of_isCompact hp⟩

private theorem infinite_univ : (univ : Set α).Infinite := fun h ↦
  p.empty_notMem (by simpa using mem_of_countable hp h.countable)

private theorem exists_nhd : ∃ (x : UltrafilterOpens p) (U : Set (UltrafilterOpens p)),
    IsOpen U ∧ x ∈ U ∧ Uᶜ.Infinite := by
  obtain ⟨J, -, hJc, hJ⟩ := Set.Infinite.exists_subset_countable_infinite (infinite_univ hp)
  obtain ⟨x, hx⟩ := Ultrafilter.nonempty_of_mem (mem_of_countable hp hJc)
  exact ⟨x, Jᶜ, fun _ ↦ mem_of_countable hp hJc, hx, (compl_compl J).symm ▸ hJ⟩

/-- A permutation that shifts a countable set and fixes all other points has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup (UltrafilterOpens p) := by
  intro hT
  have : Infinite α := infinite_univ_iff.1 (infinite_univ hp)
  let i : ℤ ↪ α := Equiv.intEquivNat.toEmbedding.trans (Infinite.natEmbedding α)
  let e : Equiv.Perm α := (Equiv.addRight (1 : ℤ)).viaEmbedding i
  have he (k : ℤ) : e (i k) = i (k + 1) := Equiv.Perm.viaEmbedding_apply _ i k
  let h : UltrafilterOpens p ≃ₜ UltrafilterOpens p := homeo hp e (range i) (countable_range i)
    fun x hx ↦ Equiv.Perm.viaEmbedding_apply_of_notMem _ i x hx
  obtain ⟨n, hn, hper⟩ := hT.out h
  let j : ℤ → UltrafilterOpens p := i
  have hiter (m : ℕ) : (h : UltrafilterOpens p → UltrafilterOpens p)^[m] (j 0) = j m := by
    induction m with
    | zero => rfl
    | succ m ih =>
      rw [Function.iterate_succ_apply', ih]
      exact (he m).trans (congrArg j (Nat.cast_succ m).symm)
  have h1 := hiter n
  rw [hper] at h1
  exact hn.ne (Int.ofNat_inj.1 (i.injective h1))

/-- The space, in the proof below. -/
local notation "Pt" => UltrafilterOpens p

/-- The homeomorphisms `y ↦ x ↦ z ↦ y` converge to the identity and their inverses do not. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup (UltrafilterOpens p) := by
  classical
  intro hG
  obtain ⟨x, U, hU, h0, hi⟩ := exists_nhd hp
  let e (q : Pt × Pt) : Pt ≃ Pt := (Equiv.swap x q.1).trans (Equiv.swap q.1 q.2)
  have he (q : Pt × Pt) (w : Pt) (hw : w ∉ ({x, q.1, q.2} : Set Pt)) : e q w = w := by
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at hw
    change Equiv.swap q.1 q.2 (Equiv.swap x q.1 w) = w
    rw [Equiv.swap_apply_of_ne_of_ne hw.1 hw.2.1, Equiv.swap_apply_of_ne_of_ne hw.2.1 hw.2.2]
  let h (q : Pt × Pt) : Pt ≃ₜ Pt := homeo hp (e q) {x, q.1, q.2} (toFinite _).countable (he q)
  have hx (q : Pt × Pt) : h q x = q.2 := by
    change Equiv.swap q.1 q.2 (Equiv.swap x q.1 x) = _
    rw [Equiv.swap_apply_left, Equiv.swap_apply_left]
  have hy (q : Pt × Pt) (h₁ : x ≠ q.1) (h₂ : x ≠ q.2) : (h q).symm x = q.1 := by
    rw [Homeomorph.symm_apply_eq]
    change _ = Equiv.swap q.1 q.2 (Equiv.swap x q.1 q.1)
    rw [Equiv.swap_apply_right, Equiv.swap_apply_of_ne_of_ne h₁ h₂]
  let l : Filter (Pt × Pt) := (cofinite ⊓ 𝓟 Uᶜ) ×ˢ (p : Filter α)
  have : (cofinite ⊓ 𝓟 Uᶜ).NeBot := hi.cofinite_inf_principal_neBot
  have : l.NeBot := prod_neBot.2 ⟨this, p.neBot⟩
  let : TopologicalSpace (Pt ≃ₜ Pt) := compactOpenHomeoTopology Pt
  have hl : Tendsto h l (𝓝 (Homeomorph.refl Pt)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK V hV hKV
    have hf := finite_of_isCompact hp hK
    rcases K.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
    · exact Eventually.of_forall fun _ ↦ mapsTo_empty _ _
    have h₁ : ∀ᶠ q in l, q.1 ∈ Kᶜ := tendsto_fst.eventually
      (mem_inf_of_left hf.compl_mem_cofinite)
    have h₂ : ∀ᶠ q in l, q.2 ∈ V ∩ Kᶜ := tendsto_snd.eventually
      (inter_mem (hV ⟨k, hKV hk⟩) (mem_of_countable hp hf.countable))
    filter_upwards [h₁, h₂] with q hq₁ hq₂ w hw
    change h q w ∈ V
    by_cases hwx : w = x
    · rw [hwx, hx]
      exact hq₂.1
    · have : h q w = w := he q w (by
        simp only [mem_insert_iff, mem_singleton_iff, not_or]
        exact ⟨hwx, fun h ↦ hq₁ (h ▸ hw), fun h ↦ hq₂.2 (h ▸ hw)⟩)
      rw [this]
      exact hKV hw
  have hs := (hG.continuous_symm.tendsto (Homeomorph.refl Pt)).comp hl
  have hev : Continuous fun f : Pt ≃ₜ Pt ↦ f x :=
    (ContinuousEvalConst.continuous_eval_const (F := C(Pt, Pt)) x).comp
      (continuous_induced_dom (f := Homeomorph.toContinuousMap))
  have h₁ := ((hev.tendsto _).comp hs).eventually_mem (hU.mem_nhds h0)
  have h₂ : ∀ᶠ q in l, q.1 ∈ Uᶜ ∧ q.1 ≠ x := tendsto_fst.eventually
    (inter_mem (mem_inf_of_right (mem_principal_self _))
      (mem_inf_of_left (finite_singleton x).compl_mem_cofinite))
  have h₃ : ∀ᶠ q in l, q.2 ≠ x := tendsto_snd.eventually
    (mem_of_countable hp (countable_singleton x))
  obtain ⟨q, hq₁, hq₂, hq₃⟩ := (h₁.and (h₂.and h₃)).exists
  refine hq₂.1 ?_
  rw [← hy q hq₂.2.symm hq₃.symm]
  exact hq₁

end Cocountable

end UltrafilterOpens

private instance : (cocountable : Filter ℝ).NeBot :=
  neBot_iff.2 fun h ↦ not_countable_univ (α := ℝ) <| by
    simpa using mem_cocountable.1 (empty_mem_iff_bot.2 h)

/-- An ultrafilter on the real numbers that contains all sets with countable complement. -/
noncomputable def realUltrafilter : Ultrafilter ℝ := Ultrafilter.of cocountable

/-- The chosen ultrafilter contains all sets with countable complement. -/
theorem realUltrafilter_le : (realUltrafilter : Filter ℝ) ≤ cocountable := Ultrafilter.of_le _

/-- The set of real numbers, with the members of an ultrafilter that contains all sets with
countable complement as nonempty open sets. -/
abbrev UltrafilterReals : Type := UltrafilterOpens realUltrafilter

namespace UltrafilterReals

/-- The space has two points. -/
instance nontrivial : Nontrivial UltrafilterReals := inferInstanceAs (Nontrivial ℝ)

/-- Points are closed. -/
instance t1Space : T1Space UltrafilterReals := UltrafilterOpens.t1Space realUltrafilter_le

/-- Every compact set is finite. -/
instance anticompactSpace : AnticompactSpace UltrafilterReals :=
  UltrafilterOpens.anticompactSpace realUltrafilter_le

/-- Countable sets are closed and not the whole space. -/
theorem not_separableSpace : ¬SeparableSpace UltrafilterReals :=
  UltrafilterOpens.not_separableSpace realUltrafilter_le

/-- The transposition of two points of an open set is supported in it. -/
instance stronglyLocallyHomogeneousSpace : StronglyLocallyHomogeneousSpace UltrafilterReals :=
  UltrafilterOpens.stronglyLocallyHomogeneousSpace realUltrafilter_le

/-- The shift of a countable set has infinite order. -/
theorem not_torsionHomeomorphismGroup : ¬TorsionHomeomorphismGroup UltrafilterReals :=
  UltrafilterOpens.not_torsionHomeomorphismGroup realUltrafilter_le

/-- Inversion of homeomorphisms is not continuous in the compact-open topology. -/
theorem not_compactOpenHomeoGroup : ¬CompactOpenHomeoGroup UltrafilterReals :=
  UltrafilterOpens.not_compactOpenHomeoGroup realUltrafilter_le

end UltrafilterReals

end TopologyByExample
