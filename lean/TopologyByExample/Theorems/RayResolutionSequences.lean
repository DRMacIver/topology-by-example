/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionTests
import all TopologyByExample.Theorems.RayResolutionTests
import TopologyByExample.Theorems.CompactTestSequences
import Mathlib.Order.OrderIsoNat
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.Positivity

/-!
# The ascending chain condition on the labels of a ray space

Compact Hausdorff subspaces detect closed sets precisely when there is
no infinite strictly increasing sequence of labels. With this condition,
a failure of openness at a point coming from higher rays is detected by
a convergent sequence whose terms are all relatively isolated. Without
the condition, even after countably many points have been deleted, a
nonconstant sequence converges to all its terms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

/-- Heights tending to zero on strictly higher rays give convergence to
the chosen point. -/
theorem tendsto_of_higher {s : ℕ → Space P} {x : Space P}
    (h : ∀ᶠ n in atTop, x.label < (s n).label)
    (ht : Tendsto (fun n ↦ (s n).height) atTop (𝓝 0)) :
    Tendsto s atTop (𝓝 x) := by
  rw [tendsto_nhds]
  intro U ho hx
  obtain ⟨V, d, -, -, hd, hs⟩ := isOpen_iff.mp ho x hx
  filter_upwards [h, ht.eventually_lt_const hd] with n hn hm
  exact hs (.inr ⟨hn, hm⟩)

/-- A failure of the ascending chain condition supplies a sequence avoiding
any prescribed countable set and converging to each of its terms. -/
theorem exists_sequence_of_not_wellFoundedGT (h : ¬WellFoundedGT P)
    {D : Set (Space P)} (hd : D.Countable) :
    ∃ s : ℕ → Space P, Function.Injective s ∧ (∀ n, s n ∉ D) ∧
      ∀ n, Tendsto s atTop (𝓝 (s n)) := by
  rw [WellFoundedGT, RelEmbedding.wellFounded_iff_isEmpty, not_isEmpty_iff] at h
  obtain ⟨f⟩ := h
  have he (n : ℕ) : ∃ t : ℝ, t ∈ Ioo 0 (1 / (n + 1 : ℝ)) ∧ t ∉ height '' D := by
    by_contra! hn
    exact (show 0 < (1 / (n + 1 : ℝ)) by positivity).not_ge
      (Cardinal.Real.Ioo_countable_iff.mp ((hd.image height).mono (fun t ht ↦ hn t ht)))
  choose t ht hm using he
  let s (n : ℕ) : Space P := ⟨f n, t n, (ht n).1⟩
  have hl : Tendsto t atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun i ↦ (ht i).1.le) (fun i ↦ (ht i).2.le)
  refine ⟨s, fun i j hij ↦ f.injective (congrArg label hij),
    fun n hs ↦ hm n ⟨s n, hs, rfl⟩, fun n ↦ tendsto_of_higher ?_ hl⟩
  exact (eventually_gt_atTop n).mono fun m hmn ↦ f.map_rel_iff.mpr hmn

private theorem tail_bound [WellFoundedGT P] {x : Space P} {A : Set (Space P)}
    (h : ∀ K : Set (Space P), IsCompact K → T2Space K →
      IsClosed ((Subtype.val : K → Space P) ⁻¹' A)) (hx : x ∉ A) :
    ∃ d > 0, ∀ y : Space P, x.label < y.label → y.height < d → y ∉ A := by
  by_contra! hb
  choose s hs ht ha using fun n : ℕ ↦ hb (1 / (n + 1 : ℝ)) (by positivity)
  have hl : Tendsto (fun n ↦ (s n).height) atTop (𝓝 0) :=
    tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
      tendsto_one_div_add_atTop_nhds_zero_nat (fun i ↦ (s i).pos.le) (fun i ↦ (ht i).le)
  obtain ⟨g, hg | hg⟩ :=
    exists_increasing_or_nonincreasing_subseq (· < ·) (fun n ↦ (s n).label)
  · exact not_strictMono_of_wellFoundedGT (fun n ↦ (s (g n)).label) (fun _ _ ↦ hg _ _)
  have hl' : Tendsto (fun n ↦ (s (g n)).height) atTop (𝓝 0) :=
    hl.comp g.strictMono.tendsto_atTop
  have hlim : Tendsto (s ∘ g) atTop (𝓝 x) :=
    tendsto_of_higher (Eventually.of_forall fun n ↦ hs (g n)) hl'
  apply hx
  refine CompactTests.mem_of_tendsto_of_tests h hlim (fun n ↦ ha (g n)) ?_
  intro n
  let y := s (g n)
  have hpos := half_pos y.pos
  have ho : IsOpen (region y.label (Ioi (y.height / 2)) 1) :=
    isOpen_region isOpen_Ioi zero_lt_one
  refine ⟨_, ho.mem_nhds (.inl ⟨rfl, half_lt_self y.pos⟩), ?_⟩
  filter_upwards [eventually_gt_atTop n, hl'.eventually_lt_const hpos] with k hnk hk
  rintro (⟨-, hgt⟩ | ⟨hgt, -⟩)
  · exact hk.not_ge (show y.height / 2 < (s (g k)).height from hgt).le
  exact hg n k hnk hgt

/-- Under the ascending chain condition, compact Hausdorff subspaces detect
closedness even for an infinite set of labels. -/
theorem kThree_of_wellFoundedGT [WellFoundedGT P] : CompactTests.KThree (Space P) := by
  constructor
  intro A h
  apply isOpen_compl_iff.mp
  apply isOpen_iff.mpr
  intro x hx
  obtain ⟨V, hv, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp
    (open_test h (isEmbedding_ray x.label))
  have hm : x.height ∈ V := by
    change (⟨x.height, x.pos⟩ : Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' V
    rw [he]
    exact hx
  obtain ⟨d, hd, hs⟩ := tail_bound h hx
  refine ⟨V, d, hv, hm, hd, ?_⟩
  rintro y (⟨hy, ht⟩ | ⟨hy, ht⟩)
  · have : (⟨y.height, y.pos⟩ : Ioi (0 : ℝ)) ∈ Subtype.val ⁻¹' V := ht
    rw [he, ← hy] at this
    exact this
  exact hs y hy ht

/-- The compact Hausdorff test is equivalent to the ascending chain
condition on the labels. -/
theorem kThree_iff : CompactTests.KThree (Space P) ↔ WellFoundedGT P := by
  refine ⟨fun hk ↦ ?_, fun _ ↦ kThree_of_wellFoundedGT⟩
  by_contra h
  obtain ⟨s, hi, -, ht⟩ := exists_sequence_of_not_wellFoundedGT h countable_empty
  exact Nat.zero_ne_one (hi (CompactTests.KThree.constant_of_tendsto_to_terms ht 0 1))

/-- A dispersion set meets every ray. -/
theorem image_label_of_dispersion {D : Set (Space P)} (hd : IsTotallyDisconnected Dᶜ) :
    label '' D = univ := by
  refine eq_univ_of_forall fun p ↦ ?_
  by_contra hm
  have hs : range (ray p) ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ ht
    exact hm ⟨ray p t, ht, rfl⟩
  have : PreconnectedSpace (Ioi (0 : ℝ)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  have hc := hd _ hs (isPreconnected_range (isEmbedding_ray p).continuous)
  have he := hc (mem_range_self (f := ray p) ⟨1, zero_lt_one⟩)
    (mem_range_self (f := ray p) ⟨2, zero_lt_two⟩)
  exact one_lt_two.ne (show (1 : ℝ) = 2 from congrArg height he)

/-- A countable dispersion set exists exactly when there are countably
many rays and no infinite strictly increasing sequence of labels. -/
theorem countableDispersion_iff :
    HasCountableDispersionSet (Space P) ↔ Countable P ∧ WellFoundedGT P := by
  refine ⟨fun h ↦ ?_, fun ⟨_, _⟩ ↦ countableDispersion⟩
  obtain ⟨D, hd, hD⟩ := h.exists_set
  constructor
  · exact countable_univ_iff.mp ((image_label_of_dispersion hD) ▸ hd.image label)
  by_contra h
  obtain ⟨s, hi, hm, ht⟩ := exists_sequence_of_not_wellFoundedGT h hd
  have hs : range s ⊆ Dᶜ := by
    rintro _ ⟨n, rfl⟩
    exact hm n
  have hc : IsPreconnected (range s) := by
    rintro U V hu hv - ⟨_, ⟨i, rfl⟩, hi⟩ ⟨_, ⟨j, rfl⟩, hj⟩
    obtain ⟨n, hn⟩ := (((ht i).eventually (hu.eventually_mem hi)).and
      ((ht j).eventually (hv.eventually_mem hj))).exists
    exact ⟨s n, mem_range_self _, hn⟩
  exact Nat.zero_ne_one (hi (hD _ hs hc (mem_range_self 0) (mem_range_self 1)))

end TopologyByExample.RayResolution
