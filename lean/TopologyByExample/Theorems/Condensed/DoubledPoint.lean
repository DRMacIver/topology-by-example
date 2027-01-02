/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.FibreTests
public import TopologyByExample.Theorems.Condensed.ChartCompactness

/-!
# Doubling a nonisolated point destroys categorical compactness

Mark a single point on the second sheet and let its base coordinate tend to the
split point through punctured neighbourhoods. Each compact family of pairs with
equal projections eventually misses every disagreement of marks, since sheet
disagreements occur on a compact set away from the split point. But the two
points over the moving coordinate always disagree. Uniform descent therefore
rules out categorical compactness, even though the condensed set is quasicompact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open CategoryTheory Filter Topology

universe u

namespace TopologyByExample.CondensedTopology.Ordinary

variable {X : Type u} [TopologicalSpace X]

namespace Double

private def base : C(X ⊕ X, X) :=
  ⟨Sum.elim id id, continuous_id.sumElim continuous_id⟩

private def side : C(X ⊕ X, Bool) :=
  ⟨Sum.elim (fun _ ↦ false) (fun _ ↦ true), continuous_const.sumElim continuous_const⟩

private theorem coverMap_eq (p : X) (x : X ⊕ X) :
    Charts.coverMap p x = WithOrigins.mk (base x) (side x) := by
  cases x <;> rfl

open scoped Classical in
private noncomputable def mark (x : X ⊕ X) (i : X) : Bool :=
  if base x = i then side x else false

private theorem eventually_mark_eq [T2Space X] (p : X) (S : CompHaus.{u})
    (a b : C(S, X ⊕ X)) (he : (Charts.coverMap p).comp a = (Charts.coverMap p).comp b) :
    ∀ᶠ i in 𝓝[≠] p, ∀ s, mark (a s) i = mark (b s) i := by
  have hab (s : S) : base (a s) = base (b s) ∧ (base (a s) = p → side (a s) = side (b s)) := by
    have h : Charts.coverMap p (a s) = Charts.coverMap p (b s) := DFunLike.congr_fun he s
    rw [coverMap_eq, coverMap_eq] at h
    exact WithOrigins.mk_eq_mk_iff.mp h
  let D := {s : S | side (a s) ≠ side (b s)}
  have hc : IsClosed D :=
    (isClosed_discrete {z : Bool × Bool | z.1 ≠ z.2}).preimage
      ((side.continuous.comp a.continuous).prodMk (side.continuous.comp b.continuous))
  have hd := (hc.isCompact.image (base.continuous.comp a.continuous)).isClosed
  have hp : p ∉ (base ∘ a) '' D := by
    rintro ⟨s, hs, h⟩
    exact hs ((hab s).2 h)
  refine eventually_of_mem (mem_nhdsWithin_of_mem_nhds (hd.isOpen_compl.mem_nhds hp))
    fun i hi s ↦ ?_
  unfold mark
  rw [← (hab s).1]
  split
  · next h => exact of_not_not fun hne ↦ hi ⟨s, hne, h⟩
  · rfl

end Double

/-- Doubling a nonisolated point of a compact Hausdorff space gives a condensed set
which is quasicompact but fails to be categorically compact. -/
public theorem not_isFinitelyPresentable_withOrigins [CompactSpace X] [T2Space X]
    (p : X) [(𝓝[≠] p).NeBot] :
    ¬IsFinitelyPresentable.{u + 1} (obj (WithOrigins X p Bool)) := by
  intro h
  have := epi_coverMap p
  have he := eventually_constant_on_fibres (Charts.coverMap p) (𝓝[≠] p) Double.mark
    (Double.eventually_mark_eq p)
  obtain ⟨i, hi, hne⟩ := (he.and eventually_mem_nhdsWithin).exists
  have e := hi (.inl i) (.inr i) (WithOrigins.mk_eq_mk_of_ne (p := p) hne false true)
  simp only [Double.mark, Double.base, ContinuousMap.coe_mk, Sum.elim_inl, Sum.elim_inr,
    id_eq, ite_true, Double.side, Bool.false_eq_true] at e

open WithOrigins in
private theorem t2Space_withOrigins [T2Space X] (p : X) (hp : IsOpen ({p} : Set X)) :
    T2Space (WithOrigins X p Bool) := by
  constructor
  intro a b hab
  obtain ⟨x, i, rfl⟩ := exists_mk a
  obtain ⟨y, j, rfl⟩ := exists_mk b
  by_cases h : x = y
  · subst y
    have hx : x = p := by
      by_contra hne
      exact hab (mk_eq_mk_of_ne hne i j)
    subst x
    have hs : IsOpen ({mk p i} : Set (WithOrigins X p Bool)) := by
      simpa only [Set.image_singleton, chart_apply] using
        (isOpenMap_chart (p := p) i _ hp)
    exact ⟨_, _, hs, isClosed_singleton.isOpen_compl, Set.mem_singleton _, hab.symm,
      disjoint_compl_right⟩
  · obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation h
    exact ⟨_, _, hu.preimage continuous_proj, hv.preimage continuous_proj,
      hx, hy, hd.preimage _⟩

/-- For a compact Hausdorff space, the condensed set obtained by doubling a point
is categorically compact exactly when the point is isolated. -/
public theorem isFinitelyPresentable_withOrigins_iff [CompactSpace X] [T2Space X] (p : X) :
    IsFinitelyPresentable.{u + 1} (obj (WithOrigins X p Bool)) ↔ IsOpen ({p} : Set X) := by
  constructor
  · intro h
    rw [isOpen_singleton_iff_punctured_nhds, ← not_neBot]
    exact fun _ ↦ not_isFinitelyPresentable_withOrigins p h
  · intro hp
    have := t2Space_withOrigins p hp
    have : CompactSpace (WithOrigins X p Bool) := WithOrigins.compactSpace
    exact isFinitelyPresentable_obj _

end TopologyByExample.CondensedTopology.Ordinary
