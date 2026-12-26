/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Constructions
import Mathlib.Order.Filter.Ultrafilter.Defs
import Mathlib.Tactic

/-!
# Replacing points by copies of a space

Let `x t` be points of a compact space `B`, and for each `t` let `h t` be a map of `B` without the
point `x t` to a compact space `Y`. We replace each point `x t` by a copy of `Y`, so that points
near `x t` are close to the point of `Y` given by `h t`. The result is a compact subspace of the
product of `B` and a power of `Y`. Two disjoint closed subsets have projections with finite
intersection. A closed set contains the whole copy of `Y` over `x t` if its projection contains a
sequence converging to `x t` whose images under `h t` are frequently near each point of `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Resolution

variable {B Y T : Type}

/-- The space in which the points `x t` are replaced by copies of `Y`. -/
abbrev Res (x : T → B) (h : T → B → Y) : Type :=
  {p : B × (T → Y) // ∀ t, p.1 = x t ∨ p.2 t = h t p.1}

variable {x : T → B} {h : T → B → Y}

/-- The projection. -/
@[expose] def proj (z : Res x h) : B := z.val.1

/-- A coordinate in `Y`. -/
@[expose] def coord (t : T) (z : Res x h) : Y := z.val.2 t

theorem coord_eq {t : T} {z : Res x h} (hz : proj z ≠ x t) : coord t z = h t (proj z) :=
  (z.property t).resolve_left hz

theorem ext_res {z z' : Res x h} (h1 : proj z = proj z') (h2 : ∀ t, coord t z = coord t z') :
    z = z' :=
  Subtype.ext (Prod.ext h1 (funext h2))

/-- The canonical point over a point of the base. -/
@[expose] def sec (x : T → B) (h : T → B → Y) (b : B) : Res x h :=
  ⟨(b, fun t ↦ h t b), fun _ ↦ Or.inr rfl⟩

@[simp] theorem proj_sec (b : B) : proj (sec x h b) = b := rfl

theorem eq_sec {z : Res x h} (hz : ∀ t, proj z ≠ x t) : z = sec x h (proj z) :=
  ext_res rfl fun t ↦ coord_eq (hz t)

open Classical in
/-- The copy of `Y` over a point `x t`. -/
@[expose] noncomputable def fib (x : T → B) (h : T → B → Y) (t : T) (y : Y) : Res x h :=
  ⟨(x t, Function.update (fun s ↦ h s (x t)) t y), fun s ↦ by
    by_cases hs : s = t
    · exact Or.inl (hs ▸ rfl)
    · exact Or.inr (Function.update_of_ne hs y (fun s ↦ h s (x t)))⟩

@[simp] theorem proj_fib (t : T) (y : Y) : proj (fib x h t y) = x t := rfl

@[simp] theorem coord_fib (t : T) (y : Y) : coord t (fib x h t y) = y := by
  classical
  exact Function.update_self t y (fun s ↦ h s (x t))

theorem eq_fib (hx : Function.Injective x) {t : T} {z : Res x h} (hz : proj z = x t) :
    z = fib x h t (coord t z) := by
  classical
  refine ext_res hz fun s ↦ ?_
  by_cases hs : s = t
  · subst hs
    exact (coord_fib _ _).symm
  · rw [coord_eq (hz ▸ fun h ↦ hs (hx h).symm), hz]
    exact (Function.update_of_ne hs (coord t z) (fun s ↦ h s (x t))).symm

variable [TopologicalSpace B] [TopologicalSpace Y]

theorem continuous_proj : Continuous (proj : Res x h → B) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_coord (t : T) : Continuous (coord t : Res x h → Y) :=
  (continuous_apply t).comp (continuous_snd.comp continuous_subtypeVal)

theorem continuous_fib (t : T) : Continuous (fib x h t) := by
  classical
  have h1 : Continuous fun y : Y ↦ Function.update (fun s ↦ h s (x t)) t y :=
    continuous_const.update t continuous_id
  exact (continuous_const.prodMk h1).subtype_mk _

theorem continuousOn_sec {s : Set B} (hs : ∀ t, ContinuousOn (h t) s) :
    ContinuousOn (sec x h) s := by
  rw [continuousOn_iff_continuous_domRestrict]
  exact (continuous_subtypeVal.prodMk (continuous_pi fun t ↦
    continuousOn_iff_continuous_domRestrict.1 (hs t))).subtype_mk _

theorem isClosed_carrier [T1Space B] [T2Space Y] (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) :
    IsClosed {p : B × (T → Y) | ∀ t, p.1 = x t ∨ p.2 t = h t p.1} := by
  rw [Set.ofPred_forall]
  refine isClosed_iInter fun t ↦ ⟨?_⟩
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  obtain ⟨h1, h2⟩ := not_or.1 hp
  have h3 : ContinuousAt (h t) p.1 := (hh t).continuousAt (isOpen_compl_singleton.mem_nhds h1)
  have h5 : ContinuousAt (fun q : B × (T → Y) ↦ q.2 t) p := by fun_prop
  have h6 : ContinuousAt (fun q : B × (T → Y) ↦ h t q.1) p := h3.comp continuousAt_fst
  have h4 : ∀ᶠ q : B × (T → Y) in 𝓝 p, q.2 t ≠ h t q.1 :=
    (h5.prodMk h6).eventually ((isClosed_diagonal.isOpen_compl).mem_nhds h2)
  filter_upwards [h4, (isOpen_compl_singleton.preimage continuous_fst).mem_nhds h1] with q h5 h6
  exact not_or.2 ⟨h6, h5⟩

variable [CompactSpace B] [T2Space B] [CompactSpace Y] [T2Space Y]

theorem compactSpace (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) : CompactSpace (Res x h) :=
  isCompact_iff_compactSpace.1 (isClosed_carrier hh).isCompact

omit [CompactSpace B] in
theorem isClosedEmbedding_fib (t : T) : IsClosedEmbedding (fib x h t) :=
  (continuous_fib t).isClosedEmbedding fun y y' hy ↦ by
    simpa using congrArg (coord t) hy

/-- Closed sets which contain whole fibres. -/
theorem fib_mem (hx : Function.Injective x) (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ)
    {S : Set (Res x h)} (hS : IsClosed S) {t : T} {c : ℕ → B} (hc : Tendsto c atTop (𝓝 (x t)))
    (hct : ∀ i, c i ≠ x t) (hcS : ∀ i, c i ∈ proj '' S) {y : Y}
    (hy : ∀ V ∈ 𝓝 y, ∃ᶠ i in atTop, h t (c i) ∈ V) : fib x h t y ∈ S := by
  have := compactSpace hh
  choose z hz hzc using hcS
  obtain ⟨L, hL, hLy⟩ := mapClusterPt_iff_ultrafilter.1 (mapClusterPt_iff_frequently.2 hy)
  obtain ⟨w, hw, hwL⟩ := hS.isCompact.ultrafilter_le_nhds (L.map z)
    (le_principal_iff.2 (mem_map.2 (univ_mem' hz)))
  have hwL' : Tendsto z L (𝓝 w) := hwL
  have h1 : proj w = x t := by
    refine tendsto_nhds_unique ((continuous_proj.tendsto w).comp hwL') ?_
    exact (hc.mono_left hL).congr fun i ↦ (hzc i).symm
  have h2 : coord t w = y := by
    refine tendsto_nhds_unique (((continuous_coord t).tendsto w).comp hwL') (hLy.congr fun i ↦ ?_)
    change h t (c i) = coord t (z i)
    rw [coord_eq (by rw [hzc]; exact hct i), hzc]
  rw [← h2, ← eq_fib hx h1]
  exact hw

/-- Disjoint closed sets have projections with finite intersection. -/
theorem finite_inter (hh : ∀ t, ContinuousOn (h t) {x t}ᶜ) {A A' : Set (Res x h)}
    (hA : IsClosed A) (hA' : IsClosed A') (hAA : Disjoint A A') :
    (proj '' A ∩ proj '' A').Finite := by
  have := compactSpace hh
  by_contra hN
  let b : ℕ ↪ ↥(proj '' A ∩ proj '' A') := Set.Infinite.natEmbedding _ hN
  choose a ha hab using fun i ↦ (b i).property.1
  choose a' ha' hab' using fun i ↦ (b i).property.2
  obtain ⟨w, hw, hwL⟩ := hA.isCompact.ultrafilter_le_nhds ((hyperfilter ℕ).map a)
    (le_principal_iff.2 (mem_map.2 (univ_mem' ha)))
  obtain ⟨w', hw', hwL'⟩ := hA'.isCompact.ultrafilter_le_nhds ((hyperfilter ℕ).map a')
    (le_principal_iff.2 (mem_map.2 (univ_mem' ha')))
  have h1 : Tendsto a (hyperfilter ℕ) (𝓝 w) := hwL
  have h2 : Tendsto a' (hyperfilter ℕ) (𝓝 w') := hwL'
  refine disjoint_left.1 hAA hw (?_ : w ∈ A')
  have : w = w' := by
    refine ext_res ?_ fun t ↦ ?_
    · refine tendsto_nhds_unique ((continuous_proj.tendsto w).comp h1) ?_
      refine ((continuous_proj.tendsto w').comp h2).congr fun i ↦ ?_
      exact (hab' i).trans (hab i).symm
    · refine tendsto_nhds_unique (((continuous_coord t).tendsto w).comp h1) ?_
      refine (((continuous_coord t).tendsto w').comp h2).congr' ?_
      have hfin : {i | (b i : B) = x t}.Finite :=
        Set.Subsingleton.finite fun i hi j hj ↦
          b.injective (Subtype.ext ((hi : (b i : B) = x t).trans (hj : (b j : B) = x t).symm))
      have h3 : ∀ᶠ i in (hyperfilter ℕ : Filter ℕ), (b i : B) ≠ x t :=
        hyperfilter_le_cofinite hfin.compl_mem_cofinite
      filter_upwards [h3] with i hi
      change coord t (a' i) = coord t (a i)
      rw [coord_eq (by rw [hab']; exact hi), coord_eq (by rw [hab]; exact hi), hab, hab']
  rw [this]
  exact hw'

end TopologyByExample.OpenProblems.Resolved.Resolution
