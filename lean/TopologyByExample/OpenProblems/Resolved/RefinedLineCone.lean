/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.Resolved.RefinedLineChain
import all TopologyByExample.OpenProblems.Resolved.RefinedLineChain
import TopologyByExample.Theorems.SparseTwin059

/-!
# A countably paracompact submetrizable space that is not completely regular

Take countably many copies of the refined line and one more point `p`. The basic neighbourhoods
of `p` consist of `p` and the points of colour greater than `2 * m` in all but finitely many
copies. This space is countably paracompact, and it has a coarser metrizable topology. The points
of colour `0` form a closed set. A continuous real function with the value `1` on this set takes
the value `1` in every neighbourhood of `p`, and so also at `p`. Hence the space is not completely
regular. In particular it has no closed embedding into a power of the real line.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.RefinedLine

/-- Countably many copies of the refined line and one more point. -/
def Cone : Type := Option (ℕ × Line)

/-- A point of a copy of the refined line. -/
def pt (i : ℕ) (x : Line) : Cone := some (i, x)

/-- The additional point. -/
def apex : Cone := none

instance : TopologicalSpace Cone where
  IsOpen U := (∀ i, IsOpen {x | pt i x ∈ U}) ∧
    (apex ∈ U → ∃ k m : ℕ, ∀ i, k ≤ i → ∀ x, 2 * m + 1 ≤ col x → pt i x ∈ U)
  isOpen_univ := ⟨fun _ ↦ by simp, fun _ ↦ ⟨0, 0, by simp⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun i ↦ (hU.1 i).inter (hV.1 i), fun h ↦ ?_⟩
    obtain ⟨k, m, h1⟩ := hU.2 h.1
    obtain ⟨k', m', h2⟩ := hV.2 h.2
    exact ⟨max k k', max m m', fun i hi x hx ↦
      ⟨h1 i (by omega) x (by omega), h2 i (by omega) x (by omega)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun i ↦ ?_, fun ⟨U, hU, h⟩ ↦ ?_⟩
    · have : {x | pt i x ∈ ⋃₀ S} = ⋃ U ∈ S, {x | pt i x ∈ U} := by
        ext x; simp
      rw [this]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1 i
    · obtain ⟨k, m, h1⟩ := (hS U hU).2 h
      exact ⟨k, m, fun i hi x hx ↦ ⟨U, hU, h1 i hi x hx⟩⟩

theorem isOpen_cone {U : Set Cone} : IsOpen U ↔ (∀ i, IsOpen {x | pt i x ∈ U}) ∧
    (apex ∈ U → ∃ k m : ℕ, ∀ i, k ≤ i → ∀ x, 2 * m + 1 ≤ col x → pt i x ∈ U) := Iff.rfl

theorem continuous_pt (i : ℕ) : Continuous (pt i) :=
  continuous_def.mpr fun _ hU ↦ hU.1 i

theorem cases_cone (z : Cone) : z = apex ∨ ∃ i x, z = pt i x := by
  rcases z with _ | ⟨i, x⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨i, x, rfl⟩

theorem pt_inj {i j : ℕ} {x y : Line} (h : pt i x = pt j y) : i = j ∧ x = y :=
  Prod.ext_iff.mp (Option.some.inj h)

theorem pt_ne_apex (i : ℕ) (x : Line) : pt i x ≠ apex := Option.some_ne_none _

/-- The coordinate belonging to a copy. -/
def coord (i : ℕ) : Cone → ℝ × ℝ
  | none => 0
  | some (j, x) => if j = i then (1, val x) else 0

theorem coord_self (i : ℕ) (x : Line) : coord i (pt i x) = (1, val x) := ite_eq_left rfl

theorem coord_ne {i j : ℕ} (h : j ≠ i) (x : Line) : coord i (pt j x) = 0 := ite_eq_right h

theorem coord_apex (i : ℕ) : coord i apex = 0 := rfl

theorem continuous_coord (i : ℕ) : Continuous (coord i) := by
  refine continuous_def.mpr fun U hU ↦ isOpen_cone.mpr ⟨fun j ↦ ?_, fun h ↦ ?_⟩
  · change IsOpen ((fun x ↦ coord i (pt j x)) ⁻¹' U)
    refine hU.preimage ?_
    by_cases h : j = i
    · subst h
      simp only [coord_self]
      exact continuous_const.prodMk continuous_val
    · simp only [coord_ne h]
      exact continuous_const
  · refine ⟨i + 1, 0, fun j hj x _ ↦ ?_⟩
    change coord i (pt j x) ∈ U
    rw [coord_ne (by omega)]
    exact h

theorem coord_injective : Function.Injective fun z i ↦ coord i z := by
  intro z w h
  rcases cases_cone z with rfl | ⟨i, x, rfl⟩ <;> rcases cases_cone w with rfl | ⟨j, y, rfl⟩
  · rfl
  · have := congrArg Prod.fst (congrFun h j)
    simp [coord_self, coord_apex] at this
  · have := congrArg Prod.fst (congrFun h i)
    simp [coord_self, coord_apex] at this
  · have h1 := congrFun h i
    by_cases hij : j = i
    · subst hij
      simp only [coord_self] at h1
      have h2 : x = y := val_injective (congrArg Prod.snd h1)
      rw [h2]
    · have := congrArg Prod.fst h1
      simp [coord_self, coord_ne hij] at this

theorem submetrizable_cone : SubmetrizableSpace Cone := by
  let F : Cone → ℕ → ℝ × ℝ := fun z i ↦ coord i z
  refine ⟨⟨TopologicalSpace.induced F inferInstance,
    (continuous_pi continuous_coord : Continuous F).le_induced, ?_⟩⟩
  let : TopologicalSpace Cone := TopologicalSpace.induced F inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ coord_injective).metrizableSpace

theorem countablyParacompact_cone : CountablyParacompactSpace Cone := by
  refine countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty fun F hF hanti he ↦ ?_
  obtain ⟨j₀, hj₀⟩ : ∃ j, apex ∉ F j := by
    by_contra! h
    have : apex ∈ ⋂ n, F n := mem_iInter.mpr h
    rw [he] at this
    exact this
  obtain ⟨k, m, hkm⟩ := (hF j₀).isOpen_compl.2 hj₀
  have hX := countablyParacompactSpace_iff_exists_open_iInter_closure_eq_empty.mp
    countablyParacompactSpace
  choose U hUo hFU hU using fun i ↦ hX (fun n ↦ pt i ⁻¹' F (j₀ + n))
    (fun n ↦ (hF _).preimage (continuous_pt i))
    (fun a b h ↦ preimage_mono (hanti (by omega)))
    (by
      refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
      have : pt i x ∈ ⋂ n, F n := mem_iInter.mpr fun n ↦
        hanti (Nat.le_add_left n j₀) (mem_iInter.mp hx n)
      rw [he] at this
      exact this)
  let V (n : ℕ) : Set Cone := {z | ∃ i x, z = pt i x ∧ x ∈ U i n ∧ (k ≤ i → col x < 2 * (m + 1))}
  have hVp (n i : ℕ) : {x | pt i x ∈ V n} =
      U i n ∩ {x | k ≤ i → col x < 2 * (m + 1)} := by
    ext x
    constructor
    · rintro ⟨j, y, h, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := pt_inj h
      exact ⟨h1, h2⟩
    · exact fun h ↦ ⟨i, x, rfl, h.1, h.2⟩
  have hVo (n : ℕ) : IsOpen (V n) := by
    refine isOpen_cone.mpr ⟨fun i ↦ ?_, fun ⟨i, x, h, _⟩ ↦ absurd h.symm (pt_ne_apex i x)⟩
    rw [hVp]
    refine (hUo i n).inter ?_
    by_cases h : k ≤ i
    · simpa only [h, true_imp_iff] using isOpen_lt (m + 1)
    · simp [h]
  have hFV (n : ℕ) : F (j₀ + n) ⊆ V n := by
    intro z hz
    rcases cases_cone z with rfl | ⟨i, x, rfl⟩
    · exact absurd (hanti (Nat.le_add_right j₀ n) hz) hj₀
    · refine ⟨i, x, rfl, hFU i n hz, fun hi ↦ ?_⟩
      by_contra hx
      exact hkm i hi x (by omega) (hanti (Nat.le_add_right j₀ n) hz)
  refine ⟨fun j ↦ if j < j₀ then univ else V (j - j₀), fun j ↦ ?_, fun j ↦ ?_, ?_⟩
  · beta_reduce
    split_ifs
    · exact isOpen_univ
    · exact hVo _
  · beta_reduce
    split_ifs with h
    · exact subset_univ _
    · have := hFV (j - j₀)
      rwa [Nat.add_sub_cancel' (not_lt.mp h)] at this
  · refine eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_
    have hz' (n : ℕ) : z ∈ closure (V n) := by
      have := mem_iInter.mp hz (j₀ + n)
      beta_reduce at this
      rwa [ite_eq_right (by omega), Nat.add_sub_cancel_left] at this
    rcases cases_cone z with rfl | ⟨i, x, rfl⟩
    · let N : Set Cone := {z | ∀ i x, z = pt i x → k ≤ i ∧ 2 * (m + 1) + 1 ≤ col x}
      have hN : IsOpen N := by
        refine isOpen_cone.mpr ⟨fun i ↦ ?_, fun _ ↦ ⟨k, m + 1, fun i hi x hx j y h ↦ ?_⟩⟩
        · have : {x | pt i x ∈ N} = {x | k ≤ i ∧ 2 * (m + 1) + 1 ≤ col x} := by
            ext x
            constructor
            · exact fun h ↦ h i x rfl
            · intro h j y hj
              obtain ⟨rfl, rfl⟩ := pt_inj hj
              exact h
          rw [this]
          by_cases h : k ≤ i
          · simpa only [h, true_and] using isOpen_ge (m + 1)
          · simp [h]
        · obtain ⟨rfl, rfl⟩ := pt_inj h
          exact ⟨hi, hx⟩
      obtain ⟨_, hz1, i, x, rfl, -, h2⟩ := mem_closure_iff.mp (hz' 0) N hN
        fun i x h ↦ absurd h.symm (pt_ne_apex i x)
      have := hz1 i x rfl
      have := h2 this.1
      omega
    · have hx : x ∈ ⋂ n, closure (U i n) := mem_iInter.mpr fun n ↦ by
        refine mem_closure_iff.mpr fun O hO hxO ↦ ?_
        have hO' : IsOpen (pt i '' O) := by
          refine isOpen_cone.mpr ⟨fun j ↦ ?_, fun ⟨y, _, h⟩ ↦ absurd h (pt_ne_apex i y)⟩
          by_cases h : i = j
          · subst h
            have : {x | pt i x ∈ pt i '' O} = O :=
              preimage_image_eq O fun a b h ↦ (pt_inj h).2
            rwa [this]
          · have : {x | pt j x ∈ pt i '' O} = ∅ :=
              eq_empty_iff_forall_notMem.mpr fun y ⟨w, _, hw⟩ ↦ h (pt_inj hw).1
            rw [this]
            exact isOpen_empty
        obtain ⟨_, ⟨y, hy, rfl⟩, hyV⟩ := mem_closure_iff.mp (hz' n) _ hO' ⟨x, hxO, rfl⟩
        exact ⟨y, hy, ((hVp n i).subset hyV).1⟩
      rw [hU i] at hx
      exact hx

theorem not_completelyRegular_cone : ¬CompletelyRegularSpace Cone := by
  intro h
  let A : Set Cone := {z | ∃ i x, z = pt i x ∧ col x = 0}
  have hA : IsClosed A := by
    refine isOpen_compl_iff.mp (isOpen_cone.mpr ⟨fun i ↦ ?_, fun _ ↦ ⟨0, 0, ?_⟩⟩)
    · have : {x | pt i x ∈ Aᶜ} = {x | col x = 0}ᶜ := by
        ext x
        refine not_congr ⟨fun ⟨j, y, h, hy⟩ ↦ ?_, fun h ↦ ⟨i, x, rfl, h⟩⟩
        obtain ⟨rfl, rfl⟩ := pt_inj h
        exact hy
      rw [this]
      exact isClosed_zero.isOpen_compl
    · rintro i - x hx ⟨j, y, h, hy⟩
      obtain ⟨rfl, rfl⟩ := pt_inj h
      omega
  obtain ⟨f, hf, hf0, hf1⟩ := h.completely_regular apex A hA
    fun ⟨i, x, h, _⟩ ↦ pt_ne_apex i x h.symm
  let g (z : Cone) : ℝ := f z
  have hg : Continuous g := continuous_subtypeVal.comp hf
  obtain ⟨k, m, hkm⟩ := (hg.isOpen_preimage (Iio 1) isOpen_Iio).2
    (show g apex < 1 by simp [g, hf0])
  obtain ⟨z, hz, hz'⟩ := exists_one (f := fun x ↦ g (pt k x)) (hg.comp (continuous_pt k))
    (fun x hx ↦ by simp [g, hf1 (show pt k x ∈ A from ⟨k, x, rfl, hx⟩)]) (m + 1)
  have : g (pt k z) < 1 := hkm k le_rfl z (by omega)
  exact this.ne hz'

/-- There is a countably paracompact submetrizable space that is not completely regular. -/
public theorem op10500 : FrontierMined.Curated100Frontier10500 :=
  ⟨Cone, inferInstance, countablyParacompact_cone, submetrizable_cone, not_completelyRegular_cone⟩

/-- There is a countably paracompact submetrizable space that is not realcompact. -/
public theorem op7771 : FrontierMined.Curated100Frontier7771 := by
  refine ⟨Cone, inferInstance, countablyParacompact_cone, submetrizable_cone, fun h ↦ ?_⟩
  exact not_completelyRegular_cone
    h.isClosedEmbedding_realEvaluation.isInducing.completelyRegularSpace

end TopologyByExample.OpenProblems.Resolved.RefinedLine
