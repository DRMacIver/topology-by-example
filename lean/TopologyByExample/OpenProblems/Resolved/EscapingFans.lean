/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClopenCodes
public import Mathlib.Topology.GDelta.MetrizableSpace

/-!
# A family of clopen copies with one extra point

Place copies of a Polish space `Y` on numbered levels. To approach the
new point one has to go to higher levels while a real-valued function
`ρ` tends to zero. Neither condition alone is sufficient.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.ClopenTree

/-- The ambient product records one occupied level and one real value. -/
abbrev Plane (Y : Type) := (ℕ → Y ⊕ Unit) × ℝ

namespace Fan

variable {Y : Type} [TopologicalSpace Y] [Inhabited Y]

/-- Recover a coordinate value, using the default at an empty slot. -/
def read : Y ⊕ Unit → Y := Sum.elim id fun _ ↦ default

theorem read_cont : Continuous (read (Y := Y)) :=
  continuous_id.sumElim continuous_const

/-- Encode a point of the nth level together with its radius. -/
def entry (ρ : Y → ℝ) (n : ℕ) (y : Y) : Plane Y :=
  (fun i ↦ if i = n then .inl y else .inr (), ρ y)

omit [Inhabited Y] in
theorem entry_cont {ρ : Y → ℝ} (hρ : Continuous ρ) (n : ℕ) :
    Continuous (entry ρ n) := by
  refine Continuous.prodMk (continuous_pi fun i ↦ ?_) hρ
  by_cases h : i = n
  · simpa only [entry, ite_eq_left h] using (continuous_inl : Continuous (@Sum.inl Y Unit))
  · simp only [ite_eq_right h]
    exact continuous_const

/-- The acceptable records are the blank row at height zero and all single entries. -/
def records (ρ : Y → ℝ) : Set (Plane Y) :=
  ({z | z.1 ≠ fun _ ↦ .inr ()} ∪ {z | z.2 = 0}) ∩
    ⋂ n, {z | z.1 n = .inr ()} ∪ {z | z = entry ρ n (read (z.1 n))}

theorem records_gdelta [PolishSpace Y] {ρ : Y → ℝ} (hρ : Continuous ρ) :
    IsGδ (records ρ) := by
  have h₀ : IsOpen {z : Plane Y | z.1 ≠ fun _ ↦ .inr ()} :=
    (isClosed_eq continuous_fst continuous_const).isOpen_compl
  refine (h₀.isGδ.union (isClosed_eq continuous_snd continuous_const).isGδ).inter
    (IsGδ.iInter fun n ↦ IsClosed.isGδ (IsClosed.union ?_ ?_))
  · exact isClosed_eq ((continuous_apply n).comp continuous_fst) continuous_const
  · exact isClosed_eq continuous_id ((entry_cont hρ n).comp
      (read_cont.comp ((continuous_apply n).comp continuous_fst)))

end Fan

/-- Numbered copies of a space, with convergence at the extra point controlled by `ρ`. -/
abbrev Fan {Y : Type} [Inhabited Y] (ρ : Y → ℝ) := ↥(Fan.records ρ)

namespace Fan

variable {Y : Type} [TopologicalSpace Y] [Inhabited Y] {ρ : Y → ℝ}

/-- The limit point of the fan. -/
def tip (ρ : Y → ℝ) : Fan ρ :=
  ⟨(fun _ ↦ .inr (), 0), Or.inr rfl, mem_iInter.mpr fun _ ↦ Or.inl rfl⟩

instance (ρ : Y → ℝ) : Inhabited (Fan ρ) := ⟨tip ρ⟩

/-- The point in level n corresponding to y. -/
def item (ρ : Y → ℝ) (n : ℕ) (y : Y) : Fan ρ := by
  refine ⟨entry ρ n y, Or.inl ?_, mem_iInter.mpr fun i ↦ ?_⟩
  · intro h
    simpa [entry] using congrFun h n
  · by_cases h : i = n
    · subst i
      right
      simp [entry, read]
    · left
      simp [entry, h]

/-- The real coordinate controlling convergence to the tip. -/
def radius (z : Fan ρ) : ℝ := z.val.2

/-- Read the nth slot of a fan point. -/
def view (n : ℕ) (z : Fan ρ) : Y := read (z.val.1 n)

/-- The clopen copy of the underlying space in slot n. -/
def level (ρ : Y → ℝ) (n : ℕ) : Set (Fan ρ) :=
  {z | z.val.1 n ≠ .inr ()}

theorem radius_cont : Continuous (radius (ρ := ρ)) := continuous_snd.comp continuous_subtypeVal

theorem view_cont (n : ℕ) : Continuous (view (ρ := ρ) n) :=
  read_cont.comp ((continuous_apply n).comp (continuous_fst.comp continuous_subtypeVal))

theorem clopen_level (ρ : Y → ℝ) (n : ℕ) : IsClopen (level ρ n) := by
  let active : Y ⊕ Unit → Bool := Sum.elim (fun _ ↦ true) fun _ ↦ false
  have hc : Continuous active := continuous_const.sumElim continuous_const
  have he : level ρ n = (fun z : Fan ρ ↦ active (z.val.1 n)) ⁻¹' {true} := by
    ext z
    change z.val.1 n ≠ .inr () ↔ active (z.val.1 n) = true
    cases z.val.1 n <;> simp [active]
  rw [he]
  exact (isClopen_discrete _).preimage (hc.comp ((continuous_apply n).comp
    (continuous_fst.comp continuous_subtypeVal)))

section
omit [TopologicalSpace Y]
@[simp] theorem view_item (n : ℕ) (y : Y) : view n (item ρ n y) = y := by
  simp [view, item, entry, read]

@[simp] theorem mem_level {n k : ℕ} {y : Y} : item ρ n y ∈ level ρ k ↔ k = n := by
  change (if k = n then Sum.inl y else Sum.inr ()) ≠ Sum.inr () ↔ _
  split <;> simp_all

theorem of_level {z : Fan ρ} {n : ℕ} (h : z ∈ level ρ n) :
    z = item ρ n (view n z) :=
  Subtype.ext ((mem_iInter.mp z.property.2 n).resolve_left h)

theorem split_tip (z : Fan ρ) : z = tip ρ ∨ ∃ n y, z = item ρ n y := by
  by_cases hz : z.val.1 = fun _ ↦ .inr ()
  · exact Or.inl (Subtype.ext (Prod.ext hz (z.property.1.resolve_left (not_not.mpr hz))))
  · obtain ⟨n, hn⟩ := Function.ne_iff.mp hz
    exact Or.inr ⟨n, view n z, of_level hn⟩

end

theorem item_cont (hρ : Continuous ρ) (n : ℕ) : Continuous (item ρ n) :=
  (entry_cont hρ n).subtype_mk _

theorem item_embedding (hρ : Continuous ρ) (n : ℕ) : IsEmbedding (item ρ n) :=
  (show LeftInverse (view n) (item ρ n) from view_item n).isEmbedding (view_cont n)
    (item_cont hρ n)

theorem detects_item (hρ : Continuous ρ) (n : ℕ) {y : Y} (hy : Detects y) :
    Detects (item ρ n y) := by
  intro I l _ f hf
  have ht := hf.map (view_cont n)
  rw [view_item] at ht
  refine ((item_cont hρ n).continuousAt.tendsto.comp (hy l _ ht)).congr' ?_
  exact (hf _ (clopen_level ρ n) (mem_level.mpr rfl)).mono fun i hi ↦ (of_level hi).symm

/-- A neighbourhood of the tip contains a uniform band on all sufficiently late levels. -/
theorem band {U : Set (Fan ρ)} (hu : U ∈ 𝓝 (tip ρ)) :
    ∃ N : ℕ, ∃ V ∈ 𝓝 (0 : ℝ), ∀ n ≥ N, ∀ y, ρ y ∈ V → item ρ n y ∈ U := by
  let l : Filter (ℕ × Y) := atTop ×ˢ comap ρ (𝓝 0)
  have h : Tendsto (fun a : ℕ × Y ↦ item ρ a.1 a.2) l (𝓝 (tip ρ)) := by
    refine tendsto_subtype_rng.mpr (Tendsto.prodMk_nhds
      (tendsto_pi_nhds.mpr fun i ↦ ?_) (tendsto_comap.comp tendsto_snd))
    apply tendsto_const_nhds.congr'
    have ht : Tendsto Prod.fst l atTop := tendsto_fst
    filter_upwards [ht.eventually (eventually_gt_atTop i)] with z hz
    rw [ite_eq_right hz.ne]
  obtain ⟨A, ha, B, hb, hsub⟩ := mem_prod_iff.mp (h hu)
  obtain ⟨N, hn⟩ := mem_atTop_sets.mp ha
  obtain ⟨V, hv, hvb⟩ := mem_comap.mp hb
  exact ⟨N, V, hv, fun n hn' y hy ↦ hsub (a := (n, y)) ⟨hn n hn', hvb hy⟩⟩

/-- Clopen tests on the separate levels can be combined if all contain a
common band about height zero. -/
theorem glue {V : Set ℝ} (hv : V ∈ 𝓝 0) (B : ℕ → Set Y)
    (hb : ∀ n, IsClopen (B n)) (hsmall : ∀ n y, ρ y ∈ V → y ∈ B n) :
    ∃ U : Set (Fan ρ), IsClopen U ∧ tip ρ ∈ U ∧
      ∀ n y, item ρ n y ∈ U → y ∈ B n := by
  let U : Set (Fan ρ) := ⋂ n, ((level ρ n)ᶜ ∪ view n ⁻¹' B n)
  have hc : IsClosed U := isClosed_iInter fun n ↦
    (clopen_level ρ n).compl.1.union ((hb n).1.preimage (view_cont n))
  have ho : IsOpen U := by
    refine isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_
    rcases split_tip z with rfl | ⟨n, y, rfl⟩
    · apply mem_of_superset (radius_cont.continuousAt.preimage_mem_nhds hv)
      intro w hw
      refine mem_iInter.mpr fun n ↦ or_iff_not_imp_left.mpr fun hn ↦ ?_
      have he := of_level (not_not.mp hn)
      rw [he] at hw
      exact hsmall n _ hw
    · have hl : item ρ n y ∈ level ρ n := mem_level.mpr rfl
      have hy := (mem_iInter.mp hz n).resolve_left (not_not.mpr hl)
      filter_upwards [(clopen_level ρ n).2.mem_nhds hl,
        ((hb n).2.preimage (view_cont n)).mem_nhds hy] with w hw hw'
      refine mem_iInter.mpr fun k ↦ or_iff_not_imp_left.mpr fun hk ↦ ?_
      have hwk : w ∈ level ρ k := not_not.mp hk
      rw [of_level hw, mem_level] at hwk
      exact hwk.symm ▸ hw'
  exact ⟨U, ⟨hc, ho⟩, mem_iInter.mpr fun _ ↦ Or.inl (not_not.mpr rfl),
    fun n y h ↦ by
      have hh := (mem_iInter.mp h n).resolve_left (not_not.mpr (mem_level.mpr rfl))
      simpa only [mem_preimage, view_item] using hh⟩

instance [TotallySeparatedSpace Y] (ρ : Y → ℝ) : TotallySeparatedSpace (Fan ρ) := by
  refine totallySeparatedSpace_iff_exists_isClopen.mpr fun x y hxy ↦ ?_
  by_cases h : ∃ n, view n x ≠ view n y
  · obtain ⟨n, hn⟩ := h
    obtain ⟨U, hu, hx, hy⟩ := exists_isClopen_of_totally_separated hn
    exact ⟨_, hu.preimage (view_cont n), hx, hy⟩
  push Not at h
  rcases split_tip x with rfl | ⟨n, a, rfl⟩
  · rcases split_tip y with rfl | ⟨n, b, rfl⟩
    · exact (hxy rfl).elim
    exact ⟨_, (clopen_level ρ n).compl, not_not.mpr rfl, not_not.mpr (mem_level.mpr rfl)⟩
  · refine ⟨_, clopen_level ρ n, mem_level.mpr rfl, fun hy ↦ hxy ?_⟩
    rw [of_level hy, ← h n, view_item]

end Fan

end TopologyByExample.OpenProblems.Resolved.ClopenTree
