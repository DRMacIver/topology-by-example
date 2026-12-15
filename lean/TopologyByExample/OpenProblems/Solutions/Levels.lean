/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.ContinuousMap.T0Sierpinski
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Homogeneous spaces from integer levels

Take integer levels, each with countably many incomparable points, and
put each point below all points on higher levels. Translations act
transitively. A continuous map raises each point above both itself and a
fixed level, giving a contraction by specialization. The absence of a
lowest level obstructs point-finite refinements. Distinct points at level
zero have infinitely many minimal common upper bounds at level one.

Large powers remain homogeneous and ultraconnected and contain the
corresponding powers of Sierpiński space, hence also a copy of βℕ.
As a second construction, put the upper-set topology on integer sequences
ordered pointwise. Diagonalization excludes both a countable dense set
and a countable subcover of the cover by all principal opens.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Levels

open FrontierMined Topology.IsUpperSet

private structure Level where
  h : ℤ
  label : ℤ

private instance : PartialOrder Level where
  le x y := x.h < y.h ∨ x = y
  le_refl _ := Or.inr rfl
  le_trans x y z h k := by
    rcases h with h | rfl
    · rcases k with k | rfl
      · exact Or.inl (h.trans k)
      · exact Or.inl h
    · exact k
  le_antisymm x y h k := by
    rcases h with h | h
    · exact k.elim (fun k ↦ (h.asymm k).elim) Eq.symm
    · exact h

private instance : TopologicalSpace Level := Topology.upperSet _
private instance : Topology.IsUpperSet Level := ⟨rfl⟩

private theorem above {x y : Level} (h : x.h < y.h) : x ≤ y := Or.inl h

private theorem cont {f : Level → Level} (hf : Monotone f) : Continuous f :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun _ _ h hx ↦ isOpen_iff_isUpperSet.mp ho (hf h) hx

private def shift (m n : ℤ) (x : Level) : Level := ⟨x.h + m, x.label + n⟩

private theorem shift_cont (m n : ℤ) : Continuous (shift m n) := by
  apply cont
  intro x y h
  rcases h with h | rfl
  · exact above (add_lt_add_left h _)
  · exact le_rfl

private instance : HomogeneousSpace Level where
  out x y := by
    refine ⟨{
      toFun := shift (y.h - x.h) (y.label - x.label)
      invFun := shift (x.h - y.h) (x.label - y.label)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := shift_cont _ _
      continuous_invFun := shift_cont _ _ }, ?_⟩
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · rintro ⟨a, b⟩
      simp only [shift, Level.mk.injEq]
      omega
    · change shift _ _ x = _
      cases y
      simp [shift]

private instance : ContractibleSpace Level := by
  let u (x : Level) : Level := ⟨max x.h 0 + 1, 0⟩
  have hu : Continuous u := by
    apply cont
    intro x y h
    rcases h with h | rfl
    · rcases (max_le_max_right 0 h.le).eq_or_lt with he | hl
      · right
        simp [u, he]
      · exact above (by dsimp [u]; omega)
    · exact le_rfl
  let f : C(Level, Level) := ⟨u, hu⟩
  refine (contractible_iff_id_nullhomotopic Level).mpr ⟨⟨0, 0⟩, ?_⟩
  apply ContinuousMap.Homotopic.trans (g := f)
  · symm
    exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show x.h < max x.h 0 + 1 by omega))
  · exact SpecializationContractions.homotopic_of_specializes fun x ↦
      specializes_iff_le.mpr (above (show 0 < max x.h 0 + 1 by omega))

private theorem cone_open (x : Level) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_compact (x : Level) : IsCompact (Ici x) := by
  classical
  refine isCompact_iff_finite_subcover.2 fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc self_mem_Ici)
  exact ⟨{i}, fun _ h ↦ mem_iUnion₂.mpr
    ⟨i, Finset.mem_singleton_self _, isOpen_iff_isUpperSet.mp (ho i) h hi⟩⟩

private theorem incoherent : ¬CoherentSpace Level := by
  intro h
  have hk := h.isCompact_inter _ _ (cone_compact ⟨0, 0⟩) (IsOpen.isSaturated (cone_open _))
    (cone_compact ⟨0, 1⟩) (IsOpen.isSaturated (cone_open _))
  let U (i : ℤ) := Ici (⟨1, i⟩ : Level)
  have hc : Ici (⟨0, 0⟩ : Level) ∩ Ici ⟨0, 1⟩ ⊆ ⋃ i, U i := by
    rintro ⟨a, b⟩ ⟨h₀, h₁⟩
    refine mem_iUnion.mpr ⟨b, ?_⟩
    change (0 : ℤ) < a ∨ Level.mk 0 0 = Level.mk a b at h₀
    change (0 : ℤ) < a ∨ Level.mk 0 1 = Level.mk a b at h₁
    change (1 : ℤ) < a ∨ Level.mk 1 b = Level.mk a b
    simp [Level.mk.injEq] at h₀ h₁ ⊢
    omega
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U (fun _ ↦ cone_open _) hc
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  obtain ⟨j, hj, hji⟩ := mem_iUnion₂.mp (hs (show Level.mk 1 i ∈ _ from
    ⟨above zero_lt_one, above zero_lt_one⟩))
  rcases hji with hji | hji
  · exact lt_irrefl 1 hji
  · exact hi ((show j = i from congrArg Level.label hji) ▸ hj)

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Level := by
  intro h
  let U (i : ℤ) := Ici (⟨i, 0⟩ : Level)
  have ho : ∀ u ∈ range U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ range U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x.h - 1, above (sub_one_lt _)⟩
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement _ (countable_range _) ho hc
  have hchoose (v : V) : ∃ i : ℤ, v.val ⊆ U i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := hr _ v.property
    exact ⟨i, hs⟩
  choose g hg using hchoose
  obtain ⟨m, hm⟩ := ((hf ⟨0, 0⟩).image g).bddBelow
  let x := Level.mk (min m 0 - 1) 0
  obtain ⟨v, hv', hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [he]; trivial)
  have h₀ : Level.mk 0 0 ∈ v := isOpen_iff_isUpperSet.mp (hv _ hv')
    (above (show min m 0 - 1 < 0 by omega)) hx
  have h₁ : m ≤ g ⟨v, hv'⟩ := hm (mem_image_of_mem g h₀)
  have h₂ : g ⟨v, hv'⟩ < min m 0 - 1 ∨ Level.mk (g ⟨v, hv'⟩) 0 = x := hg ⟨v, hv'⟩ hx
  simp only [x, Level.mk.injEq] at h₂
  omega

private theorem not_meta : ¬MetacompactSpace Level := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Level :=
  fun _ ↦ not_countablyMeta inferInstance
private theorem not_para : ¬ParacompactSpace Level := fun _ ↦ not_meta inferInstance

private abbrev Index := Opens (Ultrafilter ℕ)
private abbrev Y := Index → Level

private instance : HomogeneousSpace Y where
  out x y := by
    choose e he using fun i ↦ HomogeneousSpace.out (x i) (y i)
    exact ⟨Homeomorph.piCongrRight e, funext he⟩

private instance : UltraconnectedSpace Y := by
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨fun i ↦ ⟨min (x i).h (y i).h - 1, 0⟩, ?_, ?_⟩
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (x i).h by omega))
  · exact specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show min (x i).h (y i).h - 1 < (y i).h by omega))

private instance : PreirreducibleSpace Y where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    let z : Y := fun i ↦ ⟨max (x i).h (y i).h + 1, 0⟩
    have hxz : z ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h (y i).h + 1 by omega))
    have hyz : z ⤳ y := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (y i).h < max (x i).h (y i).h + 1 by omega))
    exact ⟨z, trivial, hxz.mem_open hu hx, hyz.mem_open hv hy⟩

private instance : ContainsBetaNat Y := by
  classical
  let f (p : Prop) : Level := if p then ⟨1, 0⟩ else ⟨0, 0⟩
  let g (x : Level) : Prop := Level.mk 1 0 ≤ x
  have hi : Function.LeftInverse g f := by
    intro p
    apply propext
    by_cases hp : p
    · simp [g, f, hp]
    · refine iff_of_false ?_ hp
      unfold g f
      rw [ite_eq_right hp]
      rintro (h | h)
      · exact (by decide : ¬ (1 : ℤ) < 0) h
      · exact one_ne_zero (congrArg Level.h h : (1 : ℤ) = 0)
  have hg : Continuous g := continuous_Prop.mpr (cone_open _)
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U ho
    by_cases h : Level.mk 0 0 ∈ U
    · have he : f ⁻¹' U = univ := eq_univ_of_forall fun p ↦
        isOpen_iff_isUpperSet.mp ho (show Level.mk 0 0 ≤ f p by
          unfold f
          split
          · exact above zero_lt_one
          · exact le_rfl) h
      rw [he]
      exact isOpen_univ
    by_cases k : Level.mk 1 0 ∈ U
    · have he : f ⁻¹' U = {True} := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_singleton_true
    · have he : f ⁻¹' U = ∅ := by ext p; by_cases hp : p <;> simp [f, hp, h, k]
      rw [he]
      exact isOpen_empty
  exact ⟨⟨_, (IsEmbedding.piMap fun _ : Index ↦ hi.isEmbedding hg hf).comp
    (productOfMemOpens_isEmbedding (Ultrafilter ℕ))⟩⟩

private theorem not_tight : ¬CountablyTightSpace Y :=
  CompactHausdorff.containsBetaNat_not_countablyTight

private theorem not_radial : ¬RadialSpace Y := containsBetaNat_not_radialSpace

private theorem not_seq : ¬SequentialSpace Y :=
  fun _ ↦ not_tight CompactHausdorff.sequential_countablyTight

private theorem not_frechet : ¬FrechetUrysohnSpace Y := fun _ ↦ not_seq inferInstance
private theorem not_first : ¬FirstCountableTopology Y := fun _ ↦ not_seq inferInstance

private theorem not_weak : ¬WeaklyLocallyCompactSpace Y := by
  classical
  intro h
  let x : Y := fun _ ↦ ⟨0, 0⟩
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  obtain ⟨U, hU, ho, hx⟩ := mem_nhds_iff.mp hx
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho _ hx
  let j (n : ℕ) : Index := ⟨{pure n}ᶜ, isClosed_singleton.isOpen_compl⟩
  have hi : Function.Injective j := by
    intro a b e
    have h' : ({pure a}ᶜ : Set (Ultrafilter ℕ)) = {pure b}ᶜ := congrArg SetLike.coe e
    exact Ultrafilter.pure_injective (singleton_injective (compl_injective h'))
  have : Infinite Index := Infinite.of_injective j hi
  obtain ⟨i, hi⟩ := Infinite.exists_notMem_finset s
  have he : (fun y : Y ↦ y i) '' K = univ := by
    refine eq_univ_of_forall fun a ↦ ⟨Function.update x i a, hU (hs ?_), Function.update_self ..⟩
    intro k hk
    rw [Function.update_of_ne (show k ≠ i from fun e ↦ hi (e ▸ hk))]
    exact (hu k hk).2
  have hk' := hk.image (continuous_apply i)
  rw [he] at hk'
  have : CompactSpace Level := ⟨hk'⟩
  exact not_para inferInstance

private theorem meagre : IsMeagre (univ : Set Y) := by
  let U (n : ℤ) := {x : Y | (x ⊥).h ≤ n}
  have hc (n : ℤ) : IsClosed (U n) := by
    have h : IsOpen {x : Level | n < x.h} := by
      refine isOpen_iff_isUpperSet.mpr ?_
      rintro x y (h | rfl) hx
      · exact lt_trans hx h
      · exact hx
    simpa [U, Set.preimage, Set.compl_ofPred] using
      (h.preimage (continuous_apply (A := fun _ : Index ↦ Level) ⊥)).isClosed_compl
  have hu (n : ℤ) : IsNowhereDense (U n) := by
    rw [IsNowhereDense, (hc n).closure_eq, eq_empty_iff_forall_notMem]
    intro x hx
    let y : Y := fun i ↦ ⟨max (x i).h n + 1, 0⟩
    have hy : y ⤳ x := specializes_pi.mpr fun i ↦ specializes_iff_le.mpr
      (above (show (x i).h < max (x i).h n + 1 by omega))
    have : max (x ⊥).h n + 1 ≤ n := (show y ∈ U n from
      interior_subset (hy.mem_open isOpen_interior hx))
    omega
  exact (isMeagre_iUnion fun n ↦ (hu n).isMeagre).mono
    fun x _ ↦ mem_iUnion.mpr ⟨(x ⊥).h, le_refl (x ⊥).h⟩

private structure Stair where
  seq : ℕ → ℤ

private instance : PartialOrder Stair :=
  PartialOrder.lift Stair.seq (by rintro ⟨a⟩ ⟨b⟩ h; exact congrArg Stair.mk h)

private instance : TopologicalSpace Stair := Topology.upperSet _
private instance : Topology.IsUpperSet Stair := ⟨rfl⟩

private instance : UltraconnectedSpace Stair :=
  ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦
    ⟨⟨x.seq ⊓ y.seq⟩, specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ x.seq from inf_le_left),
      specializes_iff_le.mpr (show x.seq ⊓ y.seq ≤ y.seq from inf_le_right)⟩

private def translate (s : ℕ → ℤ) (x : Stair) : Stair := ⟨x.seq + s⟩

private theorem translate_cont (s : ℕ → ℤ) : Continuous (translate s) :=
  continuous_def.mpr fun _ ho ↦ isOpen_iff_isUpperSet.mpr
    fun x y h hx ↦ isOpen_iff_isUpperSet.mp ho
      (show translate s x ≤ translate s y from add_le_add_left (show x.seq ≤ y.seq from h) s) hx

private instance : HomogeneousSpace Stair where
  out x y := by
    refine ⟨{
      toFun := translate (y.seq - x.seq)
      invFun := translate (x.seq - y.seq)
      left_inv := ?_
      right_inv := ?_
      continuous_toFun := translate_cont _
      continuous_invFun := translate_cont _ }, ?_⟩
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · rintro ⟨a⟩
      simp [translate, add_assoc]
    · change translate _ _ = _
      cases y
      simp [translate]

private theorem stair_open (x : Stair) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem not_lindelof : ¬LindelofSpace Stair := by
  intro h
  have hc : (univ : Set Stair) ⊆ ⋃ x, Ici x := fun x _ ↦ mem_iUnion.mpr ⟨x, self_mem_Ici⟩
  obtain ⟨s, hs, hcover⟩ := h.isLindelof_univ.elim_countable_subcover Ici stair_open hc
  obtain ⟨a, ha, _⟩ := mem_iUnion₂.mp (hcover (mem_univ ⟨0⟩))
  obtain ⟨f, rfl⟩ := hs.exists_eq_range ⟨a, ha⟩
  let y := Stair.mk fun n ↦ (f n).seq n - 1
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := mem_iUnion₂.mp (hcover (mem_univ y))
  exact (sub_one_lt ((f n).seq n)).not_ge (hn n)

private theorem not_separable : ¬SeparableSpace Stair := by
  rintro ⟨s, hs, hd⟩
  have : Nonempty Stair := ⟨⟨0⟩⟩
  obtain ⟨f, rfl⟩ := hs.exists_eq_range hd.nonempty
  let y := Stair.mk fun n ↦ (f n).seq n + 1
  obtain ⟨_, hn, n, rfl⟩ := hd.inter_open_nonempty _ (stair_open y) nonempty_Ici
  exact (lt_add_one ((f n).seq n)).not_ge (hn n)

public section

/-- TBE-OP-7311. Contains $βℕ$, ultraconnected, not weakly locally compact. -/
theorem op7311 : Curated100Frontier7311 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-8317. Contains $βℕ$, homogeneous, ultraconnected. -/
theorem op8317 : Curated100Frontier8317 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-8700. Contains $βℕ$, extremally disconnected and meagre. -/
theorem op8700 : Curated100Frontier8700 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, fun h ↦ h meagre⟩

/-- TBE-OP-9016. Contains $βℕ$, homogeneous, hyperconnected. -/
theorem op9016 : Curated100Frontier9016 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9519. Contractible, homogeneous, not paracompact. -/
theorem op9519 : Curated100Frontier9519 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_para⟩

/-- TBE-OP-9817. Homogeneous, simply connected, not countably paracompact. -/
theorem op9817 : Curated100Frontier9817 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-9847. Contractible, homogeneous, not countably metacompact. -/
theorem op9847 : Curated100Frontier9847 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10043. Homogeneous, ultraconnected, not countably tight. -/
theorem op10043 : Curated100Frontier10043 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10047. Homogeneous, ultraconnected, not Fréchet–Urysohn. -/
theorem op10047 : Curated100Frontier10047 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_frechet⟩

/-- TBE-OP-10077. Contractible, homogeneous, not countably paracompact. -/
theorem op10077 : Curated100Frontier10077 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-10256. Homogeneous, ultraconnected, not first countable. -/
theorem op10256 : Curated100Frontier10256 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_first⟩

/-- TBE-OP-10306. Contractible, homogeneous, not metacompact. -/
theorem op10306 : Curated100Frontier10306 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_meta⟩

/-- TBE-OP-10382. Homogeneous, simply connected, not countably metacompact. -/
theorem op10382 : Curated100Frontier10382 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10390. Homogeneous, ultraconnected, not hereditarily Lindelöf. -/
theorem op10390 : Curated100Frontier10390 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-10471. Homogeneous, ultraconnected, not hereditarily separable. -/
theorem op10471 : Curated100Frontier10471 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_separable CompactHausdorff.hereditarilySeparable_separable⟩

/-- TBE-OP-10485. Homogeneous, ultraconnected, not sequential. -/
theorem op10485 : Curated100Frontier10485 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-10600. Homogeneous, ultraconnected, not Lindelöf. -/
theorem op10600 : Curated100Frontier10600 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10665. Contains $βℕ$, homogeneous, strongly connected. -/
theorem op10665 : Curated100Frontier10665 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10676. Homogeneous, ultraconnected, not radial. -/
theorem op10676 : Curated100Frontier10676 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10741. Contains $βℕ$, extremally disconnected, homogeneous. -/
theorem op10741 : Curated100Frontier10741 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10856. Homogeneous, ultraconnected, not separable. -/
theorem op10856 : Curated100Frontier10856 :=
  ⟨Stair, inferInstance, inferInstance, inferInstance, not_separable⟩

/-- TBE-OP-11031. Contractible, homogeneous, not coherent. -/
theorem op11031 : Curated100Frontier11031 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-11036. Homogeneous, simply connected, not coherent. -/
theorem op11036 : Curated100Frontier11036 :=
  ⟨Level, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.Levels
