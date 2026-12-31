/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import TopologyByExample.OpenProblems.Resolved.FilteredBase.Flags
import TopologyByExample.Operators.OnePoint
import TopologyByExample.Spaces.ConcentricCircles

/-!
# Open compact images without separation assumptions

In the formulation of TBE-OP-3088 and TBE-OP-2256, the intermediate
spaces are unrestricted, and fibres of open maps are required only to
be compact. The resulting class consists of all first countable spaces.
Three steps suffice. The last step uses compact fibres with a point
whose only relative neighbourhood is the entire fibre.

Collapsing the non-isolated copy in the Alexandroff duplicate of Cantor
space shows that this class fails to be preserved by perfect maps onto
Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.UnrestrictedMobi

open RecentProgress2

variable {X : Type}

private abbrev Code (X : Type) := ℕ → {s : X → Prop // {x | s x}.Finite}

private theorem upward {s t : Code X} (h : ∀ n x, (s n).val x → (t n).val x) : t ⤳ s := by
  refine specializes_pi.mpr fun n => (subtype_specializes_iff _ _).mpr
    (specializes_pi.mpr fun x => ?_)
  by_cases hx : (s n).val x
  · rw [eq_true (h n x hx), eq_true hx]
  · rw [eq_false hx]
    exact show 𝓝 ((t n).val x) ≤ 𝓝 False by simp

private def Valid (B : X → ℕ → Set X) (s : Code X) (x : X) : Prop :=
  (∀ n, (s n).val x) ∧ (∀ n y, (s n).val y → x ∈ B y n) ∧
    ∀ᶠ n in atTop, ∀ y, (s n).val y → y = x

private abbrev Profiles (B : X → ℕ → Set X) := {s : Code X | ∃ x, Valid B s x}

variable {B : X → ℕ → Set X}

private noncomputable def proj (s : Profiles B) := s.property.choose

private theorem valid_proj (s : Profiles B) : Valid B s.val (proj s) :=
  s.property.choose_spec

private theorem proj_eq (s : Profiles B) (x : X) (h : Valid B s.val x) : proj s = x := by
  obtain ⟨n, hn⟩ := h.2.2.exists
  exact hn _ ((valid_proj s).1 n)

/-- Just the compulsory label at every stage. -/
private theorem minimum (h : ∀ x n, x ∈ B x n) (x : X) :
    ∃ s : Profiles B, proj s = x ∧ ∀ t : Profiles B, proj t = x → t ⤳ s := by
  let s : Code X := fun _ => ⟨fun y => y = x, finite_singleton x⟩
  have hs : Valid B s x := by
    refine ⟨fun _ => rfl, ?_, Eventually.of_forall fun _ _ hy => hy⟩
    rintro n y (rfl : y = x)
    exact h y n
  refine ⟨⟨s, x, hs⟩, proj_eq _ _ hs, fun t ht => (subtype_specializes_iff _ _).mpr ?_⟩
  refine upward fun n y hy => ?_
  rw [show y = x from hy, ← ht]
  exact (valid_proj t).1 n

private theorem compact_proj (h : ∀ x n, x ∈ B x n) (x : X) :
    IsCompact (proj (B := B) ⁻¹' {x}) := by
  obtain ⟨s, hs, hm⟩ := minimum h x
  refine isCompact_of_finite_subcover fun U ho hc => ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hs)
  exact ⟨{i}, fun t ht => mem_iUnion₂.mpr ⟨i, by simp, (hm t ht).mem_open (ho i) hi⟩⟩

variable [TopologicalSpace X]

private theorem continuous_proj (hb : ∀ x, (𝓝 x).HasAntitoneBasis (B x)) :
    Continuous (proj (B := B)) := by
  refine continuous_def.mpr fun U hU => isOpen_iff_forall_mem_open.mpr fun s hs => ?_
  obtain ⟨n, hn⟩ := (hb (proj s)).mem_iff.mp (hU.mem_nhds hs)
  have hc : Continuous (fun s : Profiles B => (s.val n).val) :=
    continuous_subtypeVal.comp ((continuous_apply n).comp continuous_subtypeVal)
  refine ⟨_, ?_, isOpen_singleton_true.preimage ((continuous_apply (proj s)).comp hc),
    eq_true ((valid_proj s).1 n)⟩
  intro t ht
  exact hn ((valid_proj t).2.1 n _ (of_eq_true ht))

private def truncate (s : Code X) (m n : ℕ) : {t : X → Prop // {x | t x}.Finite} :=
  if n ≤ m then s n else ⟨fun _ => False, finite_empty⟩

omit [TopologicalSpace X] in
private theorem tendsto_truncate (s : Code X) : Tendsto (truncate s) atTop (𝓝 s) := by
  refine tendsto_pi_nhds.mpr fun n => tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_ge_atTop n] with m hm
  exact (ite_eq_left hm).symm

private theorem open_proj (ho : ∀ x n, x ∈ B x n ∧ IsOpen (B x n)) :
    IsOpenMap (proj (B := B)) := by
  intro U hU
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hU
  refine isOpen_iff_forall_mem_open.mpr ?_
  rintro _ ⟨s, hs, rfl⟩
  have hev : ∀ᶠ m in atTop, truncate s.val m ∈ V := tendsto_truncate _ (hv.mem_nhds hs)
  obtain ⟨m, hm⟩ := hev.exists
  let W := ⋂ n ∈ Iic m, ⋂ y ∈ {y | (s.val n).val y}, B y n
  have hW : IsOpen W := (finite_Iic m).isOpen_biInter fun n _ =>
    (s.val n).property.isOpen_biInter fun y _ => (ho y n).2
  refine ⟨W, ?_, hW, mem_iInter₂.mpr fun n _ =>
    mem_iInter₂.mpr fun y hy => (valid_proj s).2.1 n y hy⟩
  intro z hz
  let t : Code X := fun n => ⟨fun y => y = z ∨ (truncate s.val m n).val y,
    (truncate s.val m n).property.insert z⟩
  have ht : Valid B t z := by
    refine ⟨fun _ => Or.inl rfl, ?_, ?_⟩
    · intro n y hy
      rcases hy with h | h
      · rw [h]
        exact (ho z n).1
      by_cases hn : n ≤ m
      · rw [truncate, ite_eq_left hn] at h
        exact mem_iInter₂.mp (mem_iInter₂.mp hz n hn) y h
      · rw [truncate, ite_eq_right hn] at h
        exact False.elim h
    · filter_upwards [eventually_gt_atTop m] with n hn
      intro y hy
      exact hy.resolve_right (by simp [truncate, hn.not_ge])
  exact ⟨⟨t, z, ht⟩, (upward (t := t) (s := truncate s.val m)
    (fun _ _ hy => Or.inr hy)).mem_open hv hm, proj_eq _ _ ht⟩

/-- Three steps suffice when the intermediate spaces are unrestricted. -/
public theorem three_steps [FirstCountableTopology X] : InMobiGen 3 X := by
  choose B ho hb using fun x : X => (nhds_basis_opens x).exists_antitone_subbasis
  have h (x : X) (n : ℕ) := (ho x n).1
  obtain ⟨M, N, _, _, p, q, hM, -, -, hp, hq⟩ := FilteredBase.from_positive (Profiles B)
  refine Or.inr ⟨_, _, proj, ?_, continuous_proj hb, open_proj ho, ?_, compact_proj h⟩
  · refine Or.inr ⟨N, _, q, ?_, hq.1, hq.2.1, hq.2.2.1, fun y => (hq.2.2.2 y).1⟩
    exact Or.inr ⟨M, _, p, hM, hp.1, hp.2.1, hp.2.2.1, fun y => (hp.2.2.2 y).1⟩
  · intro x
    obtain ⟨s, hs, -⟩ := minimum h x
    exact ⟨s, hs⟩

/-- Every generation consists entirely of first countable spaces. -/
public theorem first_countable {n : ℕ} (h : InMobiGen n X) : FirstCountableTopology X := by
  induction n generalizing X with
  | zero =>
    have : MetrizableSpace X := h
    infer_instance
  | succ n ih =>
    rcases h with h | ⟨Y, _, f, hY, hc, ho, hs, -⟩
    · exact ih h
    have : FirstCountableTopology Y := ih hY
    have hf : IsOpenQuotientMap f := ⟨hs, hc, ho⟩
    refine ⟨fun x => ?_⟩
    obtain ⟨y, rfl⟩ := hs x
    rw [← hf.map_nhds_eq]
    infer_instance

/-- TBE-OP-3088, for the class without separation restrictions. -/
public theorem op3088 : ArhangelskiiMobiFiniteGenerationBound := by
  refine ⟨3, ?_⟩
  rintro X _ ⟨n, h⟩
  have := first_countable h
  exact three_steps

open AlexandroffDuplicate

/-- Identify all the inner points of the Alexandroff duplicate. -/
private def collapse : AlexandroffDuplicate X → OnePoint (WithDiscreteTopology X)
  | (_, false) => OnePoint.infty
  | (x, true) => ↑(WithTopology.toTopology ⊥ x)

omit [TopologicalSpace X] in
private theorem collapse_onto [Nonempty X] : Surjective (collapse (X := X)) := by
  intro y
  induction y using OnePoint.rec with
  | infty =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨inner x, rfl⟩
  | coe d => exact ⟨outer d.ofTopology, rfl⟩

private theorem continuous_collapse [T2Space X] : Continuous (collapse (X := X)) := by
  refine continuous_def.mpr fun U hU => ?_
  by_cases hi : OnePoint.infty ∈ U
  · let A := ((↑) ⁻¹' U : Set (WithDiscreteTopology X))ᶜ
    have ha : A.Finite := ((OnePoint.isOpen_iff_of_mem hi).mp hU).2.finite_of_discrete
    have he : (collapse ⁻¹' U)ᶜ = (outer ∘ WithTopology.equiv X ⊥) '' A := by
      ext x
      induction x using AlexandroffDuplicate.induction with
      | inner y =>
        change OnePoint.infty ∉ U ↔ _
        simp [hi]
      | outer y =>
        constructor
        · exact fun h => ⟨WithTopology.toTopology ⊥ y, h, rfl⟩
        · rintro ⟨d, hd, he⟩
          rw [← outer_inj.mp he]
          exact hd
    exact isClosed_compl_iff.mp (he ▸ (ha.image _).isClosed)
  · refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
    induction x using AlexandroffDuplicate.induction with
    | inner y => exact (hi hx).elim
    | outer y => exact ⟨_, singleton_subset_iff.mpr hx, isOpen_singleton_outer y, rfl⟩

private theorem not_first_countable {D : Type} [TopologicalSpace D]
    [DiscreteTopology D] [Uncountable D] : ¬ FirstCountableTopology (OnePoint D) := by
  intro h
  obtain ⟨⟨K, hk, hu⟩⟩ := sigmaCompactSpace_of_isCountablyGenerated_nhds_infty (X := D)
  have hc := countable_iUnion fun n => (hk n).finite_of_discrete.countable
  rw [hu] at hc
  exact not_countable_univ hc

/-- TBE-OP-2256. A perfect Hausdorff image of a first countable compactum
can fail to be first countable. -/
public theorem op2256 : ¬ ArhangelskiiMobiPreservedByPerfectMaps := by
  intro h
  let K := ℕ → Bool
  have : Uncountable K := Cardinal.aleph0_lt_mk_iff.mp (by
    simp [K, Cardinal.aleph0_lt_continuum])
  have : Uncountable (WithDiscreteTopology K) :=
    (WithTopology.equiv K ⊥).uncountable_iff.mpr inferInstance
  have hc := continuous_collapse (X := K)
  have hs := collapse_onto (X := K)
  have hp : IsPerfectMap (collapse (X := K)) :=
    ⟨hc, hc.isClosedMap, hs, fun y => (isClosed_singleton.preimage hc).isCompact⟩
  obtain ⟨n, hn⟩ := h _ _ _ ⟨3, three_steps⟩ inferInstance hp hs
  exact not_first_countable (first_countable hn)

end TopologyByExample.OpenProblems.Resolved.UnrestrictedMobi
