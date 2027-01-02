/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Bound
import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Theorems.AlphaInjection
import TopologyByExample.Theorems.AlphaThreeBounds

/-!
# Growth of ordinary fibres near an infinite fibre

If a Hausdorff space maps openly to a space with an infinite fibre over y,
all fibres near y are arbitrarily large. For compact spaces mapping to an
ordinary convergent sequence with finite ordinary fibres, failure of α₁
also forces large pseudocharacter on the non-isolated part of the limit
fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology OnePoint
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open Cardinals CardinalCharacteristics

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X]

/-- An open map with an infinite fibre has arbitrarily large fibres
on entire neighbourhoods of the given image point. -/
theorem eventually_large_fibres {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    {y : Y} (ho : IsOpenMap f) (h : (f ⁻¹' {y}).Infinite) (m : ℕ) :
    ∀ᶠ z in 𝓝 y, Nonempty (Fin m ↪ ↥(f ⁻¹' {z})) := by
  let g (i : Fin m) := (h.natEmbedding _ i.val).val
  have hg : Injective g := Subtype.val_injective.comp
    ((h.natEmbedding _).injective.comp Fin.val_injective)
  obtain ⟨U, hu, hd⟩ := (finite_range g).t2_separation
  have hv : ∀ᶠ z in 𝓝 y, ∀ i, z ∈ f '' U (g i) := by
    refine eventually_all.mpr fun i ↦ (ho _ (hu _).2).mem_nhds ?_
    exact ⟨g i, (hu _).1, (h.natEmbedding _ i.val).property⟩
  refine hv.mono fun z hz ↦ ?_
  choose a ha he using hz
  refine ⟨⟨fun i ↦ ⟨a i, he i⟩, fun i j hij ↦ ?_⟩⟩
  have eq : a i = a j := congrArg Subtype.val hij
  exact by_contra fun hn ↦ disjoint_left.mp
    (hd (mem_range_self i) (mem_range_self j) (hg.ne hn)) (ha i) (eq.symm ▸ ha j)

variable {f : X → OnePoint ℕ} {r : ℕ → ℕ}

/-- With an infinite limit fibre, the prescribed ordinary sizes have
to tend to infinity. -/
theorem divergent_of_open (ho : IsOpenMap f) (h : (f ⁻¹' {∞}).Infinite)
    (hs : ∀ n, Nonempty (Fin (r n + 1) ≃ ↥(f ⁻¹' {↑n}))) :
    Tendsto r atTop atTop := by
  have ht : Tendsto (OnePoint.some : ℕ → OnePoint ℕ) atTop (𝓝 (∞ : OnePoint ℕ)) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    obtain ⟨V, hv, hv', hm⟩ := mem_nhds_iff.mp hu
    rw [← Nat.cofinite_eq_atTop]
    exact (((OnePoint.isOpen_def.mp hv').1 hm).finite_of_discrete).subset
      fun n hn h' ↦ hn (hv h')
  refine tendsto_atTop.mpr fun m ↦ ?_
  filter_upwards [ht.eventually (eventually_large_fibres ho h (m + 1))] with n hn
  let e := hn.some.trans (hs n).some.symm.toEmbedding
  have hle := Fintype.card_le_of_injective e e.injective
  simpa only [Fintype.card_fin, Nat.succ_le_succ_iff] using hle

variable [CompactSpace X]

/-- A continuous map onto a convergent sequence with finite ordinary
fibres can fail to have α₁ upstairs only if the non-isolated part of
the limit fibre has pseudocharacter at least 𝔟. -/
theorem lower_limit_psi (hf : Continuous f) (hs : ∀ n : ℕ, (f ⁻¹' {↑n}).Finite)
    (hn : ¬Space .one X) :
    Cardinal.lift.{u} boundingNumber ≤
      pseudocharacter ↥((f ⁻¹' {∞}) ∩ cbDerivedSet univ) := by
  by_contra! hp
  apply hn
  refine of_compact_fibres (by simp) hf hf.isClosedMap
    (fun _ ↦ (isClosed_singleton.preimage hf).isCompact) ?_ fort
  intro y
  cases y using OnePoint.rec with
  | infty => exact hp
  | coe n =>
    apply (pseudocharacter_le_card _).trans_lt
    refine max_lt ?_ (small_of_countable ((hs n).countable.mono inter_subset_left))
    rw [← Cardinal.lift_aleph0.{u, 0}]
    exact Cardinal.lift_lt.mpr aleph0_lt_boundingNumber

/-- In a compact Hausdorff space mapping openly and continuously to
the convergent sequence, finite ordinary sizes which fail to diverge
force α₁ on the entire domain. -/
theorem one_of_nondivergent (hf : Continuous f) (ho : IsOpenMap f)
    (hs : ∀ n, Nonempty (Fin (r n + 1) ≃ ↥(f ⁻¹' {↑n})))
    (hr : ¬Tendsto r atTop atTop) : Space .one X := by
  have hfin (y) : (f ⁻¹' {y}).Finite := by
    cases y using OnePoint.rec with
    | infty => exact by_contra fun hn ↦ hr (divergent_of_open ho hn hs)
    | coe n => exact Finite.of_equiv _ (hs n).some
  exact ⟨fun x ↦ Selects.lift_finite_fibre (fort.out (f x)) (by simp) hf hf.isClosedMap
    (hfin _)⟩

end TopologyByExample.Alpha
