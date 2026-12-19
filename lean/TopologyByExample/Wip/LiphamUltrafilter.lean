/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Wip.LiphamGeneral
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Combinatorics.Hindman
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.TypeStar

/-!
# A homogeneous Lipham space from an idempotent ultrafilter

Fix a free idempotent ultrafilter `p` on the additive group `ℤ` (it exists by the Ellis–Numakura
argument behind Hindman's theorem). Declare a set `O ⊆ ℤ` open when `O - x ∈ p` for every
`x ∈ O`. Translations are homeomorphisms of this topology, and every residue class is clopen,
since `p` contains `nℤ` for every `n ≥ 1`.

Take continuum many copies `{i} × ℤ` of this space, indexed by `ℕ ⊕ ℝ`, and let `F` be the sum of
`p` along a free ultrafilter `q` concentrated on the countably many copies indexed by `ℕ`. The
space `UltrafilterCopies` has the same points as the sum of the copies; its nonempty open sets are
the open sets of the sum that belong to `F`.

* Every set in `F` contains an open set in `F`, the *star* of the set.
* The nonempty open sets pairwise meet, so the space is irreducible (hyperconnected). Hence it is
  connected and locally connected, and not Hausdorff.
* A set outside `F` carries the topology of the sum, so it is totally disconnected. Since one of
  any two complementary sets lies outside `F`, the space is biconnected.
* Removing a point leaves a set in `F`, which is irreducible, so there is no dispersion point.
* Moving finitely many copies around and translating inside them preserves `F`. So the space is
  homogeneous.
* The union `D` of the countably many copies indexed by `ℕ` is a countable open dense set; its
  complement lies outside `F`. So the space is separable and has a countable dispersion set.
* `D` together with one point of another copy is dense but not open, so the space is not
  countable dense homogeneous. Deleting the points of `D` one at a time shows that it is not
  Baire.
* The cover by `D` together with one further copy has no countable subcover, so the space is not
  Lindelöf, not σ-compact, not compact and not paracompact.
* It is not first countable.

## Main results

* `LiphamUltrafilter.UltrafilterCopies`: the space, with `T1Space`, `BiconnectedSpace`,
  `¬HasDispersionPoint`, `SeparableSpace`, `HasCountableDispersionSet`, `LocallyConnectedSpace` and
  `HomogeneousSpace`, and the negations of `T2Space` (hence of every stronger separation axiom and
  of metrizability), `FirstCountableTopology`, `SecondCountableTopology`, `LindelofSpace`,
  `ParacompactSpace`, `BaireSpace`, `CompactSpace`, `SigmaCompactSpace` and
  `CountableDenseHomogeneousSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LiphamUltrafilter

attribute [local instance] Ultrafilter.add Ultrafilter.addSemigroup

/-! ### A free idempotent ultrafilter on the integers -/

/-- A finite sum of a sequence of positive integers is positive. -/
theorem pos_of_FS {a : Stream' ℤ} (ha : ∀ n, 0 < a.get n) {m : ℤ} (hm : Hindman.FS a m) :
    0 < m := by
  induction hm with
  | head a => exact ha 0
  | of_tail a m _ ih => exact ih fun n ↦ ha (n + 1)
  | cons a m _ ih => exact add_pos (ha 0) (ih fun n ↦ ha (n + 1))

/-- There is a free idempotent ultrafilter on `ℤ`. -/
theorem exists_free_idempotent :
    ∃ p : Ultrafilter ℤ, p + p = p ∧ ∀ k : ℤ, ∀ᶠ x in (p : Filter ℤ), x ≠ k := by
  obtain ⟨U, hU, hFS⟩ := Hindman.exists_idempotent_ultrafilter_le_FS (Stream'.const (1 : ℤ))
  refine ⟨U, hU, fun k ↦ ?_⟩
  by_contra h
  have hk : ∀ᶠ x in (U : Filter ℤ), x = k := by
    simpa using Ultrafilter.eventually_not.2 h
  have h2 : ∀ᶠ x in (U : Filter ℤ), ∀ᶠ y in (U : Filter ℤ), x + y = k :=
    (Ultrafilter.eventually_add U U fun m ↦ m = k).1 (by rw [hU]; exact hk)
  obtain ⟨x, hx, hxk, hFSx⟩ := (h2.and (hk.and hFS)).exists
  obtain ⟨y, hy, hyk⟩ := (hx.and hk).exists
  have := pos_of_FS (fun _ ↦ one_pos) hFSx
  omega

/-- A fixed free idempotent ultrafilter on `ℤ`. -/
noncomputable def p : Ultrafilter ℤ := exists_free_idempotent.choose

theorem p_add_p : p + p = p := exists_free_idempotent.choose_spec.1

theorem p_ne (k : ℤ) : ∀ᶠ x in (p : Filter ℤ), x ≠ k := exists_free_idempotent.choose_spec.2 k

/-- Idempotence of `p`, in the form used below. -/
theorem p_idem {P : ℤ → Prop} (h : ∀ᶠ x in (p : Filter ℤ), P x) :
    ∀ᶠ x in (p : Filter ℤ), ∀ᶠ y in (p : Filter ℤ), P (x + y) :=
  (Ultrafilter.eventually_add p p P).1 (by rw [p_add_p]; exact h)

/-- `p` is free: it avoids every finite set. -/
theorem p_notMem_finite {s : Set ℤ} (hs : s.Finite) : ∀ᶠ x in (p : Filter ℤ), x ∉ s := by
  refine Ultrafilter.compl_mem_iff_notMem.2 fun h ↦ ?_
  obtain ⟨x, -, hx⟩ := Ultrafilter.eq_pure_of_finite_mem hs h
  have := p_ne x
  rw [hx] at this
  simp at this

/-- `p` contains every subgroup `nℤ` with `n ≠ 0`: its image in `ℤ/n` is an idempotent
ultrafilter on a finite group, hence the point mass at `0`. -/
theorem p_zmod (n : ℕ) [NeZero n] : ∀ᶠ x in (p : Filter ℤ), ((x : ℤ) : ZMod n) = 0 := by
  obtain ⟨r, hr⟩ := (p.map ((↑) : ℤ → ZMod n)).eq_pure_of_finite
  have h : ∀ᶠ x in (p : Filter ℤ), ((x : ℤ) : ZMod n) = r := by
    have : {r} ∈ p.map ((↑) : ℤ → ZMod n) := by
      rw [hr]
      exact Ultrafilter.mem_pure.2 rfl
    exact Ultrafilter.mem_map.1 this
  filter_upwards [p_idem h] with x hx
  obtain ⟨y, hxy, hy⟩ := (hx.and h).exists
  push_cast at hxy
  rw [hy] at hxy
  simpa using hxy

/-! ### The indices and the ultrafilter `F` -/

/-- The indices of the copies: countably many, followed by continuum many. -/
abbrev Idx := ℕ ⊕ ℝ

/-- A free ultrafilter on the indices concentrated on the countably many copies. -/
noncomputable def q : Ultrafilter Idx := (hyperfilter ℕ).map Sum.inl

theorem q_ne (i : Idx) : ∀ᶠ j in (q : Filter Idx), j ≠ i := by
  have : {n : ℕ | Sum.inl n = i}.Finite :=
    Set.Subsingleton.finite fun a ha b hb ↦ Sum.inl_injective (ha.trans hb.symm)
  exact compl_mem_hyperfilter_of_finite this

theorem q_inl : ∀ᶠ j in (q : Filter Idx), j ∈ range Sum.inl :=
  Ultrafilter.mem_map.2 (univ_mem' (f := (hyperfilter ℕ : Filter ℕ)) fun n ↦
    mem_range_self (f := (Sum.inl : ℕ → Idx)) n)

theorem q_ge (n : ℕ) : ∀ᶠ j in (q : Filter Idx), ∃ m, n ≤ m ∧ j = Sum.inl m :=
  hyperfilter_le_cofinite (Nat.cofinite_eq_atTop ▸ (eventually_ge_atTop n).mono
    fun m hm ↦ ⟨m, hm, rfl⟩ : ∀ᶠ m in cofinite, ∃ k, n ≤ k ∧ (Sum.inl m : Idx) = Sum.inl k)

/-- The points of the space: the disjoint union of the copies of `ℤ`. -/
def UltrafilterCopies : Type := Idx × ℤ

/-- The sum of `p` along `q`. -/
noncomputable def F : Ultrafilter UltrafilterCopies := q.bind fun i ↦ p.map (Prod.mk i)

theorem mem_F {S : Set UltrafilterCopies} :
    S ∈ F ↔ ∀ᶠ i in (q : Filter Idx), ∀ᶠ x in (p : Filter ℤ), ((i, x) : UltrafilterCopies) ∈ S :=
  Iff.rfl

theorem F_inter {S T : Set UltrafilterCopies} (hS : S ∈ F) (hT : T ∈ F) : S ∩ T ∈ F :=
  Filter.inter_mem (f := (F : Filter UltrafilterCopies)) hS hT

theorem F_mono {S T : Set UltrafilterCopies} (hS : S ∈ F) (h : S ⊆ T) : T ∈ F :=
  Filter.mem_of_superset (f := (F : Filter UltrafilterCopies)) hS h

/-- Open sets of the sum of the copies, each copy carrying the topology of `p`. -/
def IsYOpen (U : Set UltrafilterCopies) : Prop :=
  ∀ z ∈ U, ∀ᶠ y in (p : Filter ℤ), ((z.1, z.2 + y) : UltrafilterCopies) ∈ U

/-- The topology: the empty set and the open sets of the sum that belong to `F`. -/
instance : TopologicalSpace UltrafilterCopies where
  IsOpen U := IsYOpen U ∧ (U.Nonempty → U ∈ F)
  isOpen_univ := ⟨fun _ _ ↦ univ_mem' fun _ ↦ trivial, fun _ ↦ univ_mem⟩
  isOpen_inter _ _ hU hV :=
    ⟨fun z hz ↦ (hU.1 z hz.1).and (hV.1 z hz.2),
      fun ⟨z, hz⟩ ↦ F_inter (hU.2 ⟨z, hz.1⟩) (hV.2 ⟨z, hz.2⟩)⟩
  isOpen_sUnion _ hS :=
    ⟨fun z ⟨U, hUS, hzU⟩ ↦ ((hS U hUS).1 z hzU).mono fun _ hy ↦ ⟨U, hUS, hy⟩,
      fun ⟨_, U, hUS, hzU⟩ ↦ F_mono ((hS U hUS).2 ⟨_, hzU⟩) (subset_sUnion_of_mem hUS)⟩

namespace UltrafilterCopies

theorem isOpen_iff {U : Set UltrafilterCopies} : IsOpen U ↔ IsYOpen U ∧ (U.Nonempty → U ∈ F) :=
  Iff.rfl

theorem mem_F_of_isOpen {U : Set UltrafilterCopies} (hU : IsOpen U) (hne : U.Nonempty) : U ∈ F :=
  hU.2 hne

theorem isOpen_of_isYOpen_of_superset {U G : Set UltrafilterCopies} (hU : IsYOpen U) (hG : G ∈ F)
    (hGU : G ⊆ U) : IsOpen U :=
  ⟨hU, fun _ ↦ F_mono hG hGU⟩

theorem isYOpen_union {U V : Set UltrafilterCopies} (hU : IsYOpen U) (hV : IsYOpen V) :
    IsYOpen (U ∪ V) := by
  rintro z (hz | hz)
  · exact (hU z hz).mono fun _ h ↦ Or.inl h
  · exact (hV z hz).mono fun _ h ↦ Or.inr h

/-- A union of whole copies is open in the sum. -/
theorem isYOpen_of_fst {U : Set UltrafilterCopies} (h : ∀ z w : UltrafilterCopies, z.1 = w.1 →
    z ∈ U → w ∈ U) : IsYOpen U :=
  fun z hz ↦ Eventually.of_forall fun _ ↦ h z _ rfl hz

/-! ### The star of a set -/

/-- The star of `T`: the points of `T` at which `T` is large for `p`. -/
def star (T : Set UltrafilterCopies) : Set UltrafilterCopies :=
  {z | z ∈ T ∧ ∀ᶠ y in (p : Filter ℤ), ((z.1, z.2 + y) : UltrafilterCopies) ∈ T}

theorem star_subset (T : Set UltrafilterCopies) : star T ⊆ T := fun _ h ↦ h.1

theorem isYOpen_star (T : Set UltrafilterCopies) : IsYOpen (star T) := by
  intro z hz
  have h2 := p_idem hz.2
  filter_upwards [hz.2, h2] with y hy hy'
  refine ⟨hy, hy'.mono fun w hw ↦ ?_⟩
  simpa [add_assoc] using hw

theorem star_mem {T : Set UltrafilterCopies} (hT : T ∈ F) : star T ∈ F := by
  rw [mem_F] at hT ⊢
  filter_upwards [hT] with i hi
  filter_upwards [hi, p_idem hi] with x hx hx'
  exact ⟨hx, hx'⟩

theorem isOpen_star {T : Set UltrafilterCopies} (hT : T ∈ F) : IsOpen (star T) :=
  ⟨isYOpen_star T, fun _ ↦ star_mem hT⟩

/-! ### Irreducibility -/

theorem isPreirreducible_of_mem {T : Set UltrafilterCopies} (hT : T ∈ F) : IsPreirreducible T :=
  fun _ _ hu hv ⟨_, _, hxu⟩ ⟨_, _, hyv⟩ ↦
    Ultrafilter.nonempty_of_mem (F_inter hT (F_inter (hu.2 ⟨_, hxu⟩) (hv.2 ⟨_, hyv⟩)))

instance : Nonempty UltrafilterCopies := ⟨((Sum.inl 0, 0) : Idx × ℤ)⟩

instance : Nontrivial UltrafilterCopies := by
  refine ⟨⟨((Sum.inl 0, 0) : Idx × ℤ), ((Sum.inl 0, 1) : Idx × ℤ), fun h ↦ ?_⟩⟩
  have := congrArg Prod.snd (h : ((Sum.inl 0, 0) : Idx × ℤ) = (Sum.inl 0, 1))
  simp at this

instance : IrreducibleSpace UltrafilterCopies where
  isPreirreducible_univ := isPreirreducible_of_mem univ_mem
  toNonempty := inferInstance

theorem isPreconnected_of_mem {T : Set UltrafilterCopies} (hT : T ∈ F) : IsPreconnected T :=
  (isPreirreducible_of_mem hT).isPreconnected

/-! ### Sets with finite traces on the copies -/

/-- The complement of a set meeting every copy in a finite set is open. -/
theorem isOpen_compl_of_finite {Z : Set UltrafilterCopies}
    (hZ : ∀ i : Idx, {x : ℤ | ((i, x) : UltrafilterCopies) ∈ Z}.Finite) : IsOpen Zᶜ := by
  refine ⟨fun z _ ↦ ?_, fun _ ↦ mem_F.2 (Eventually.of_forall fun i ↦ p_notMem_finite (hZ i))⟩
  exact p_notMem_finite (s := (fun y ↦ z.2 + y) ⁻¹' {x | ((z.1, x) : UltrafilterCopies) ∈ Z})
    ((hZ z.1).preimage (add_right_injective z.2).injOn)

instance : T1Space UltrafilterCopies := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_compl_of_finite fun i ↦ (Set.finite_singleton x.2).subset fun y hy ↦ ?_
  have hy' : ((i, y) : Idx × ℤ) = x := hy
  exact (congrArg Prod.snd hy').symm ▸ rfl

theorem compl_singleton_mem (x : UltrafilterCopies) : ({x}ᶜ : Set UltrafilterCopies) ∈ F :=
  mem_F_of_isOpen isOpen_compl_singleton (by
    obtain ⟨y, hy⟩ := exists_ne x
    exact ⟨y, hy⟩)

instance : Infinite UltrafilterCopies := inferInstanceAs (Infinite (Idx × ℤ))

/-! ### Separation axioms -/

theorem not_t2Space : ¬T2Space UltrafilterCopies := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne UltrafilterCopies
  obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hxy
  obtain ⟨z, hzu, hzv⟩ := nonempty_preirreducible_inter hu hv ⟨x, hxu⟩ ⟨y, hyv⟩
  exact huv.le_bot ⟨hzu, hzv⟩

theorem not_regularSpace : ¬RegularSpace UltrafilterCopies :=
  not_regularSpace_of_not_t2Space not_t2Space

theorem not_completelyRegularSpace : ¬CompletelyRegularSpace UltrafilterCopies :=
  not_completelyRegularSpace_of_not_t2Space not_t2Space

theorem not_normalSpace : ¬NormalSpace UltrafilterCopies :=
  not_normalSpace_of_not_t2Space not_t2Space

theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace UltrafilterCopies :=
  not_perfectlyNormalSpace_of_not_t2Space not_t2Space

theorem not_metrizableSpace : ¬MetrizableSpace UltrafilterCopies :=
  not_metrizableSpace_of_not_t2Space not_t2Space

theorem not_isCompletelyMetrizableSpace : ¬IsCompletelyMetrizableSpace UltrafilterCopies :=
  not_isCompletelyMetrizableSpace_of_not_t2Space not_t2Space

/-! ### Small sets are totally disconnected -/

/-- A set outside `F` is totally disconnected: two of its points are separated by a box made of
a residue class in a copy, enlarged on both sides by an open set in `F` missing the set. -/
theorem isTotallyDisconnected_of_compl_mem {S : Set UltrafilterCopies} (hS : Sᶜ ∈ F) :
    IsTotallyDisconnected S := by
  intro t htS ht a hat b hbt
  by_contra hab
  let n : ℕ := (a.2 - b.2).natAbs + 1
  let K : Set UltrafilterCopies := {z | z.1 = a.1 ∧ ((z.2 : ℤ) : ZMod n) = a.2}
  have hK : IsYOpen K := fun z hz ↦ (p_zmod n).mono fun y hy ↦ ⟨hz.1, by
    push_cast
    rw [hy, add_zero]
    exact hz.2⟩
  have hKc : IsYOpen Kᶜ := fun z hz ↦ (p_zmod n).mono fun y hy hzy ↦ hz ⟨hzy.1, by
    have := hzy.2
    push_cast at this
    rwa [hy, add_zero] at this⟩
  let G := star Sᶜ
  have hG : G ∈ F := star_mem hS
  have hu : IsOpen (K ∪ G) :=
    isOpen_of_isYOpen_of_superset (isYOpen_union hK (isYOpen_star _)) hG subset_union_right
  have hv : IsOpen (Kᶜ ∪ G) :=
    isOpen_of_isYOpen_of_superset (isYOpen_union hKc (isYOpen_star _)) hG subset_union_right
  have haK : a ∈ K := ⟨rfl, rfl⟩
  have hbK : b ∉ K := by
    rintro ⟨h1, h2⟩
    have hdvd : (n : ℤ) ∣ a.2 - b.2 := (ZMod.intCast_eq_intCast_iff_dvd_sub _ _ _).1 h2
    have hne : a.2 - b.2 ≠ 0 := by
      intro h0
      exact hab (Prod.ext h1.symm (by omega))
    have := Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdvd
      (by simp only [Int.natAbs_natCast, n]; omega)
    exact hne this
  obtain ⟨z, hzt, hzu, hzv⟩ := ht _ _ hu hv (fun z _ ↦ by
    by_cases hz : z ∈ K
    · exact Or.inl (Or.inl hz)
    · exact Or.inr (Or.inl hz)) ⟨a, hat, Or.inl haK⟩ ⟨b, hbt, Or.inl hbK⟩
  have hzG : z ∈ G := by
    rcases hzu with hzK | hzG
    · rcases hzv with hzK' | hzG
      · exact absurd hzK hzK'
      · exact hzG
    · exact hzG
  exact star_subset _ hzG (htS hzt)

/-! ### Connectedness properties -/

instance : BiconnectedSpace UltrafilterCopies where
  partition_subsingleton s t _ ht hst hunion := by
    by_cases hs : s ∈ F
    · refine Or.inr (isTotallyDisconnected_of_compl_mem (F_mono hs ?_) t subset_rfl ht)
      exact fun x hx hxt ↦ hst.le_bot ⟨hx, hxt⟩
    · refine Or.inl (isTotallyDisconnected_of_compl_mem ?_ s subset_rfl ‹_›)
      exact Ultrafilter.compl_mem_iff_notMem.2 hs

theorem not_hasDispersionPoint : ¬HasDispersionPoint UltrafilterCopies := by
  rintro ⟨x, hx⟩
  have hsub := hx _ subset_rfl (isPreconnected_of_mem (compl_singleton_mem x))
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨z, hz⟩ := (Set.toFinite {x, y}).infinite_compl.nonempty
  simp only [mem_compl_iff, mem_insert_iff, mem_singleton_iff, not_or] at hz
  exact hz.2 (hsub hz.1 hy)

instance : LocallyConnectedSpace UltrafilterCopies := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  refine ⟨interior U, interior_subset, isOpen_interior, mem_interior_iff_mem_nhds.2 hU, ?_⟩
  have hne : (interior U).Nonempty := ⟨x, mem_interior_iff_mem_nhds.2 hU⟩
  exact ⟨hne, isPreconnected_of_mem (mem_F_of_isOpen isOpen_interior hne)⟩

/-! ### The countable open dense set `D` -/

/-- The union of the countably many copies indexed by `ℕ`. -/
def D : Set UltrafilterCopies := {z | z.1 ∈ range Sum.inl}

theorem D_countable : D.Countable := by
  have : D ⊆ range fun z : ℕ × ℤ ↦ ((Sum.inl z.1, z.2) : UltrafilterCopies) := by
    rintro ⟨i, x⟩ ⟨n, rfl⟩
    exact ⟨(n, x), rfl⟩
  exact (countable_range _).mono this

theorem D_mem : D ∈ F := mem_F.2 (q_inl.mono fun _ hi ↦ Eventually.of_forall fun _ ↦ hi)

theorem isOpen_D : IsOpen D :=
  ⟨isYOpen_of_fst fun _ w h hz ↦ (show w.1 ∈ range Sum.inl from h ▸ hz), fun _ ↦ D_mem⟩

theorem D_nonempty : D.Nonempty := ⟨((Sum.inl 0, 0) : Idx × ℤ), 0, rfl⟩

theorem dense_D : Dense D := isOpen_D.dense D_nonempty

instance : SeparableSpace UltrafilterCopies := ⟨⟨D, D_countable, dense_D⟩⟩

instance : HasCountableDispersionSet UltrafilterCopies :=
  ⟨⟨D, D_countable, isTotallyDisconnected_of_compl_mem (by rw [compl_compl]; exact D_mem)⟩⟩

/-- The point `0` of the copy indexed by `0 : ℝ`, outside `D`. -/
def z₀ : UltrafilterCopies := ((Sum.inr 0, 0) : Idx × ℤ)

theorem z₀_notMem_D : z₀ ∉ D := by
  rintro ⟨n, hn⟩
  exact Sum.inl_ne_inr hn

theorem not_isOpen_D_insert : ¬IsOpen (insert z₀ D) := by
  intro h
  obtain ⟨y, hy, hy0⟩ := ((h.1 z₀ (mem_insert _ _)).and (p_ne 0)).exists
  rcases hy with hy | hy
  · have := congrArg Prod.snd hy
    simp only [z₀] at this
    exact hy0 (by simpa using this)
  · rcases hy with ⟨n, hn⟩
    exact Sum.inl_ne_inr hn

theorem not_countableDenseHomogeneousSpace :
    ¬CountableDenseHomogeneousSpace UltrafilterCopies := by
  rintro ⟨h⟩
  obtain ⟨e, he⟩ := h D (insert z₀ D) D_countable dense_D (D_countable.insert z₀)
    (dense_D.mono (subset_insert _ _))
  exact not_isOpen_D_insert (he ▸ e.isOpenMap D isOpen_D)

theorem not_baireSpace : ¬BaireSpace UltrafilterCopies := by
  intro _
  have hd : Dense (⋂ d ∈ D, ({d}ᶜ : Set UltrafilterCopies)) :=
    dense_biInter_of_isOpen (fun _ _ ↦ isOpen_compl_singleton) D_countable
      fun d _ ↦ isOpen_compl_singleton.dense ⟨_, (exists_ne d).choose_spec⟩
  have hsub : (⋂ d ∈ D, ({d}ᶜ : Set UltrafilterCopies)) ⊆ Dᶜ := fun z hz hzD ↦
    (mem_iInter₂.1 hz z hzD) rfl
  obtain ⟨z, hzD, hzD'⟩ := (hd.mono hsub).inter_open_nonempty D isOpen_D D_nonempty
  exact hzD' hzD

/-! ### Failure of the covering properties -/

/-- `D` together with the copy indexed by `r : ℝ`. -/
def cover (r : ℝ) : Set UltrafilterCopies := D ∪ {z | z.1 = Sum.inr r}

theorem isOpen_cover (r : ℝ) : IsOpen (cover r) :=
  isOpen_of_isYOpen_of_superset (isYOpen_union (isOpen_D.1) (isYOpen_of_fst fun _ w h hz ↦
    (show w.1 = Sum.inr r from h ▸ hz))) D_mem subset_union_left

theorem iUnion_cover : ⋃ r, cover r = univ := by
  refine eq_univ_of_forall fun z ↦ ?_
  obtain ⟨i, x⟩ := z
  rcases i with n | r
  · exact mem_iUnion.2 ⟨0, Or.inl ⟨n, rfl⟩⟩
  · exact mem_iUnion.2 ⟨r, Or.inr rfl⟩

/-- No countable subfamily of the cover covers the space. -/
theorem not_countable_subcover {R : Set ℝ} (hR : R.Countable) : ¬univ ⊆ ⋃ r ∈ R, cover r := by
  intro h
  obtain ⟨s, hs⟩ : ∃ s, s ∉ R := by
    by_contra! hall
    exact Cardinal.not_countable_real (hR.mono fun x _ ↦ hall x)
  obtain ⟨r, hr, hzr⟩ := mem_iUnion₂.1 (h (mem_univ (((Sum.inr s, 0) : Idx × ℤ) :
    UltrafilterCopies)))
  rcases hzr with ⟨n, hn⟩ | hzr
  · exact Sum.inl_ne_inr hn
  · exact hs (Sum.inr_injective hzr ▸ hr)

theorem not_lindelofSpace : ¬LindelofSpace UltrafilterCopies := by
  intro _
  obtain ⟨R, hR, hcov⟩ := isLindelof_univ.elim_countable_subcover cover isOpen_cover
    (iUnion_cover ▸ subset_rfl)
  exact not_countable_subcover hR hcov

theorem not_compactSpace : ¬CompactSpace UltrafilterCopies := fun _ ↦
  not_lindelofSpace inferInstance

theorem not_sigmaCompactSpace : ¬SigmaCompactSpace UltrafilterCopies := fun _ ↦
  not_lindelofSpace inferInstance

/-- An irreducible paracompact space is compact: a locally finite family of nonempty open sets in
an irreducible space is finite. -/
theorem compactSpace_of_paracompactSpace (_ : ParacompactSpace UltrafilterCopies) :
    CompactSpace UltrafilterCopies := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨v, hvo, hvc, hvlf, hvu⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨x₀⟩ := (inferInstance : Nonempty UltrafilterCopies)
  obtain ⟨W, hW, hWfin⟩ := hvlf x₀
  obtain ⟨W', hW'W, hW'o, hx₀⟩ := mem_nhds_iff.1 hW
  have hF : {i | (v i).Nonempty}.Finite := hWfin.subset fun i hi ↦
    (nonempty_preirreducible_inter (hvo i) hW'o hi ⟨x₀, hx₀⟩).mono
      (inter_subset_inter_right _ hW'W)
  refine ⟨hF.toFinset, fun x _ ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc ▸ mem_univ x : x ∈ ⋃ i, v i)
  exact mem_biUnion (hF.mem_toFinset.2 ⟨x, hi⟩) (hvu i hi)

theorem not_paracompactSpace : ¬ParacompactSpace UltrafilterCopies := fun _ ↦
  not_compactSpace (compactSpace_of_paracompactSpace ‹_›)

/-! ### First countability -/

theorem not_firstCountableTopology : ¬FirstCountableTopology UltrafilterCopies := by
  intro _
  obtain ⟨U, hU⟩ := (𝓝 z₀).exists_antitone_basis
  have hUF : ∀ n, U n ∈ F := fun n ↦ by
    have hmem := hU.mem n
    exact F_mono (mem_F_of_isOpen isOpen_interior ⟨z₀, mem_interior_iff_mem_nhds.2 hmem⟩)
      interior_subset
  have hpick : ∀ n, ∃ m x, n ≤ m ∧ ((Sum.inl m, x) : UltrafilterCopies) ∈ U n := fun n ↦ by
    obtain ⟨i, hi, ⟨m, hm, rfl⟩⟩ := ((mem_F.1 (hUF n)).and (q_ge n)).exists
    obtain ⟨x, hx⟩ := hi.exists
    exact ⟨m, x, hm, hx⟩
  choose m x hm hx using hpick
  let Z : Set UltrafilterCopies := range fun n ↦ ((Sum.inl (m n), x n) : UltrafilterCopies)
  have hZ : IsOpen Zᶜ := isOpen_compl_of_finite fun i ↦ by
    refine ((Set.finite_Iic (i.elim id fun _ ↦ 0)).image x).subset ?_
    rintro y ⟨k, hk⟩
    have h1 := congrArg Prod.fst hk
    have h2 := congrArg Prod.snd hk
    simp only at h1 h2
    refine ⟨k, ?_, h2⟩
    rw [← h1]
    exact hm k
  have hz₀ : z₀ ∈ Zᶜ := by
    rintro ⟨k, hk⟩
    exact Sum.inl_ne_inr (congrArg Prod.fst hk)
  obtain ⟨n, hn⟩ := hU.mem_iff.1 (hZ.mem_nhds hz₀)
  exact hn (hx n) ⟨n, rfl⟩

theorem not_secondCountableTopology : ¬SecondCountableTopology UltrafilterCopies := fun _ ↦
  not_firstCountableTopology inferInstance

/-! ### Homogeneity -/

/-- Permuting the copies by `σ` and translating the copy `i` by `f i`. -/
def move (σ : Equiv.Perm Idx) (f : Idx → ℤ) (z : UltrafilterCopies) : UltrafilterCopies :=
  ((σ z.1, z.2 + f z.1) : Idx × ℤ)

/-- If `σ` and `f` are trivial on a set of indices in `q`, the move is continuous. -/
theorem isOpen_preimage_move {σ : Equiv.Perm Idx} {f : Idx → ℤ}
    (hσ : ∀ᶠ i in (q : Filter Idx), σ i = i ∧ f i = 0) {U : Set UltrafilterCopies}
    (hU : IsOpen U) : IsOpen (move σ f ⁻¹' U) := by
  refine ⟨fun z hz ↦ ?_, fun ⟨z, hz⟩ ↦ ?_⟩
  · filter_upwards [hU.1 _ hz] with y hy
    change ((σ z.1, z.2 + y + f z.1) : Idx × ℤ) ∈ U
    rwa [add_right_comm]
  · have hUF := mem_F.1 (hU.2 ⟨_, hz⟩)
    refine mem_F.2 ?_
    filter_upwards [hUF, hσ] with i hi hσi
    change ∀ᶠ x in (p : Filter ℤ), ((σ i, x + f i) : Idx × ℤ) ∈ U
    rw [hσi.1, hσi.2]
    simpa using hi

/-- The move as a homeomorphism. -/
def moveHomeomorph (σ : Equiv.Perm Idx) (f : Idx → ℤ)
    (hσ : ∀ᶠ i in (q : Filter Idx), σ i = i ∧ f i = 0) :
    UltrafilterCopies ≃ₜ UltrafilterCopies where
  toFun := move σ f
  invFun := move σ⁻¹ fun j ↦ -f (σ⁻¹ j)
  left_inv z := by
    obtain ⟨i, x⟩ := z
    simp [move]
    rfl
  right_inv z := by
    obtain ⟨i, x⟩ := z
    simp [move]
    rfl
  continuous_toFun := continuous_def.2 fun _ ↦ isOpen_preimage_move hσ
  continuous_invFun := continuous_def.2 fun _ ↦ isOpen_preimage_move (hσ.mono fun i hi ↦ by
    have h1 : σ⁻¹ i = i := by rw [Equiv.Perm.inv_eq_iff_eq, hi.1]
    simp [h1, hi.2])

instance : HomogeneousSpace UltrafilterCopies := by
  refine ⟨fun a b ↦ ?_⟩
  obtain ⟨i, x⟩ := a
  obtain ⟨j, y⟩ := b
  let f : Idx → ℤ := fun k ↦ if k = i then y - x else 0
  have hσ : ∀ᶠ k in (q : Filter Idx), Equiv.swap i j k = k ∧ f k = 0 := by
    filter_upwards [q_ne i, q_ne j] with k hki hkj
    exact ⟨Equiv.swap_apply_of_ne_of_ne hki hkj, by simp [f, hki]⟩
  refine ⟨moveHomeomorph _ f hσ, ?_⟩
  change ((Equiv.swap i j i, x + f i) : Idx × ℤ) = (j, y)
  simp [f]

/-! ### The positive values, named -/

theorem nontrivial : Nontrivial UltrafilterCopies := inferInstance

theorem t1Space : T1Space UltrafilterCopies := inferInstance

theorem biconnectedSpace : BiconnectedSpace UltrafilterCopies := inferInstance

theorem separableSpace : SeparableSpace UltrafilterCopies := inferInstance

theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCopies := inferInstance

theorem locallyConnectedSpace : LocallyConnectedSpace UltrafilterCopies := inferInstance

theorem homogeneousSpace : HomogeneousSpace UltrafilterCopies := inferInstance

end UltrafilterCopies

end TopologyByExample.LiphamUltrafilter
