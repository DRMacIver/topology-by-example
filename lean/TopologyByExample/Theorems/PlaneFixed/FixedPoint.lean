/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.Crossing
public import TopologyByExample.Theorems.PlaneFixed.Selection
import Mathlib.Tactic.Linarith
import TopologyByExample.Theorems.SubcontinuumMaps

/-!
# The fixed-point theorem for uniquely arcwise connected plane continua

An alternating pair of tracks is impossible by the winding obstruction. The canonical
graph closure therefore contains no nontrivial indecomposable continuum. Apply the
fixed-point theorem for maps from subcontinua, then project to the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PlaneFixed

/-! ## Exclusion of alternating crossings

Use the second and fourth selected arms to define a cut. At the first and
third arms the two labels prescribe different banks for this cut. The winding
comparison excludes that situation, hence the original indecomposable
subcontinuum cannot occur.
-/

section

open Set Function Filter Topology unitInterval TopologicalSpace

namespace Arms

variable {ι : Type} {A : Arms (Option ι)} {ε : ℝ} {F : Finset ι} {U V : A.Track ε}

theorem Alternating.impossible [Countable ι] (h : Alternating F U V) (hp : A.Punctures)
    (hs : Disjoint (U.projection F) (V.projection F)) : False := by
  obtain ⟨a, ha⟩ := U.first.allowed.terminal F
  obtain ⟨b, hb⟩ := V.first.allowed.terminal F
  obtain ⟨c, hc⟩ := U.second.allowed.terminal F
  obtain ⟨d, hd⟩ := V.second.allowed.terminal F
  have h' := h.crossing hp hs ha hb hc hd
  obtain ⟨h₁, h₂, h₃⟩ := h
  have hf := h₁.nonempty
  have h₄ := h₂.trans h₃ U.second.allowed V.second.allowed
  have h₅ := h₁.trans h₄ V.first.allowed V.second.allowed
  have hab := ha.ne hb U.first.allowed V.first.allowed h₁
  have had := ha.ne hd U.first.allowed V.second.allowed h₅
  have hcb := (hb.ne hc V.first.allowed U.second.allowed h₂).symm
  have hcd := hc.ne hd U.second.allowed V.second.allowed h₃
  have hdb := (hb.ne hd V.first.allowed V.second.allowed h₄).symm
  have e := h'.constant hab had hcb hcd hdb (ha.cuts hf) (hc.cuts hf)
  have ho : A.mid a ∉ range (A.cut d b) :=
    fun hm ↦ (A.cut_cell hdb hm (A.mid_cell a)).elim had hab
  have ho' : A.mid c ∉ range (A.cut d b) :=
    fun hm ↦ (A.cut_cell hdb hm (A.mid_cell c)).elim hcd hcb
  have hA := tests_of_compatible (ha.compatible U.first.allowed)
  have hC := tests_of_compatible (hc.compatible U.second.allowed)
  obtain ⟨i, rfl, hi, hbi, hci⟩ := hb.before V.first.allowed U.second.allowed h₂
  have hai : U.first.label i = 0 := le_antisymm
    ((h₁.le U.first.allowed V.first.allowed i).trans hbi.le) (U.first.allowed.bit i).bounds.1
  cases d with
  | none =>
    have eq := e (A.trace_cuts hi)
    rw [hA.single _ hi ho, hC.single _ hi ho', hai, hci] at eq
    exact zero_ne_one eq
  | some j =>
    have hij : i ≠ j := fun h ↦ hdb (congrArg some h.symm)
    have hj := hd.1
    have haj : U.first.label j = 0 := le_antisymm
      ((h₅.le U.first.allowed V.second.allowed j).trans hd.2.1.le) (U.first.allowed.bit j).bounds.1
    have hcj : U.second.label j = 0 := le_antisymm
      ((h₃.le U.second.allowed V.second.allowed j).trans hd.2.1.le)
      (U.second.allowed.bit j).bounds.1
    have eq := e (A.bridge_cuts hi hj hij)
    rw [hA.pair _ hi _ hj hij ho, hC.pair _ hi _ hj hij ho', hai, hci, haj, hcj] at eq
    linarith

variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D] [ConnectedSpace D]
  [SecondCountableTopology D] [Nontrivial D] [Countable ι] {e : D → Point ι}

theorem Candidate.impossible (h : A.Candidate e ε) : False := by
  obtain ⟨U, V, F, ha, hd⟩ := h.alternating
  obtain ⟨_, hs, he⟩ := Track.refine hd F
  exact (ha.mono hs).impossible h.punctures he

/-- A nondegenerate indecomposable continuum cannot embed in the canonical
graph closure. -/
theorem Punctures.no_indecomposable (h : A.Punctures) (hi : IndecomposableSpace D)
    (he : IsEmbedding e) (hy : range e ⊆ A.Y) : False := by
  obtain ⟨z, hz, hs⟩ := h.embed_Z hi he hy
  obtain ⟨ε, hε, hl⟩ := large_projection hz hs
  exact (show A.Candidate z ε from ⟨h, hi, hz, hs, hε, hl⟩).impossible

end Arms

end

/-! ## Fixed points of uniquely arcwise connected plane continua

Lift a self-map to the compact connected graph closure. The fixed-point
alternative for hereditarily unicoherent continua now forces a fixed point,
since a nondegenerate indecomposable subcontinuum has been excluded.
Finally transport the conclusion to any space embedding in the plane.

The affirmative fixed-point theorem is due to Charles L. Hagopian,
Trans. Amer. Math. Soc. 248 (1979), 85–104. This proof uses the real
argument graph and Deklan Webster's fixed-point alternative (`SubcontinuumMaps`).
-/

section

open Set Function Filter Topology unitInterval

theorem Arms.Punctures.fixed {ι : Type} [Countable ι] {A : Arms (Option ι)} (h : A.Punctures)
    {f : ℂ → ℂ} (hf : ContinuousOn f A.base) (hm : MapsTo f A.base A.base) :
    ∃ x ∈ A.base, f x = x := by
  obtain ⟨g, hg, hs, he⟩ := h.map_lift hf hm
  let G : A.Y → A.Y := fun y ↦ ⟨g y.val, hs y.property⟩
  have hc : Continuous G :=
    (hg.comp_continuous continuous_subtypeVal (fun y ↦ y.property)).subtype_mk
      (fun y ↦ hs y.property)
  let : CompactSpace A.Y := isCompact_iff_compactSpace.mp A.compact_Y
  let : ConnectedSpace A.Y := isConnected_iff_connectedSpace.mp A.connected_Y
  rcases SubcontinuumMaps.exists_fixed_or_indecomposable (HasLifts.unicoherent h.lift_Y) hc with
    ⟨y, hy⟩ | ⟨W, hw, hw', hn, hi, _⟩
  · exact ⟨_, A.proj_Y y.property, (he _ y.property).symm.trans
      (congrArg (fun x : A.Y ↦ x.val.1) hy)⟩
  let : CompactSpace W := isCompact_iff_compactSpace.mp hw
  let : ConnectedSpace W := isConnected_iff_connectedSpace.mp hw'
  let : Nontrivial W := nontrivial_coe_sort.mpr hn
  have he' : IsEmbedding (fun x : W ↦ x.val.val) :=
    IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  exact (h.no_indecomposable hi he' (range_subset_iff.mpr fun x ↦ x.val.property)).elim

/-- The fixed-point theorem for compact uniquely arcwise connected subsets of
the complex plane, expressed with ambient maps. -/
theorem ArcTree.fixed {X : Set ℂ} (h : ArcTree X) (hk : IsCompact X)
    {f : ℂ → ℂ} (hf : ContinuousOn f X) (hm : MapsTo f X X) :
    ∃ x ∈ X, f x = x := by
  obtain ⟨ι, hc, A, rfl, hp⟩ := h.arms hk
  exact hp.fixed hf hm

variable {X : Type} [TopologicalSpace X] [T2Space X] [PathConnectedSpace X] {e : X → ℂ}

omit [T2Space X] in
theorem inverse_on_range (he : IsEmbedding e) : ContinuousOn (invFun e) (range e) :=
  he.isInducing.continuousOn_iff.mpr (continuousOn_id.congr fun _ hx ↦ invFun_eq hx)

private theorem pull_arc (he : IsEmbedding e) {x y : ℂ} {p : Path x y}
    (hp : Injective p) (hs : range p ⊆ range e) :
    ∃ u : I ≃ₜ range (invFun e ∘ p), (u 0).val = invFun e x ∧ (u 1).val = invFun e y := by
  have hc := (inverse_on_range he).comp_continuous p.continuous
    (fun t ↦ hs (mem_range_self t))
  have hi : Injective (invFun e ∘ p) := by
    intro s t h
    apply hp
    exact (invFun_eq (hs (mem_range_self s))).symm.trans
      ((congrArg e h).trans (invFun_eq (hs (mem_range_self t))))
  exact ⟨(hc.isClosedEmbedding hi).isEmbedding.toHomeomorph,
    congrArg (invFun e) p.source, congrArg (invFun e) p.target⟩

theorem arcTree_range (he : IsEmbedding e)
    (hu : ∀ (x y : X) (A B : Set X),
      (∃ u : I ≃ₜ A, (u 0).val = x ∧ (u 1).val = y) →
      (∃ u : I ≃ₜ B, (u 0).val = x ∧ (u 1).val = y) → A = B) :
    ArcTree (range e) := by
  apply ArcTree.of_unique (by simpa using isPathConnected_univ.image he.continuous)
  intro x y a b ha hb hsa hsb
  have eq := hu _ _ _ _ (pull_arc he ha hsa) (pull_arc he hb hsb)
  have hh (p : Path x y) (hs : range p ⊆ range e) :
      e '' range (invFun e ∘ p) = range p := by
    rw [← range_comp]
    exact congrArg range (funext fun t ↦ invFun_eq (hs (mem_range_self t)))
  rw [← hh a hsa, ← hh b hsb, eq]

/-- Every continuous self-map of a compact uniquely arcwise connected space
embeddable in the plane has a fixed point. -/
theorem fixedPoint [CompactSpace X] (he : IsEmbedding e)
    (hu : ∀ (x y : X) (A B : Set X),
      (∃ u : I ≃ₜ A, (u 0).val = x ∧ (u 1).val = y) →
      (∃ u : I ≃ₜ B, (u 0).val = x ∧ (u 1).val = y) → A = B)
    {f : X → X} (hf : Continuous f) : ∃ x, f x = x := by
  have h := (he.continuous.comp hf).comp_continuousOn (inverse_on_range he)
  obtain ⟨y, hy, hey⟩ := (arcTree_range he hu).fixed (isCompact_range he.continuous) h
    (fun _ _ ↦ mem_range_self _)
  exact ⟨invFun e y, he.injective (hey.trans (invFun_eq hy).symm)⟩

end

end TopologyByExample.PlaneFixed
