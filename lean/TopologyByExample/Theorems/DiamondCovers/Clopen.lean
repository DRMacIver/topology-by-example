/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Levels

/-!
# A club of clopen initial unions

On a stationary set of failures choose one boundary point per stage. After
thinning on a club, the closures of these points form a discrete family.
The guesses of diamond colour this family so that its locally finite
expansion contradicts the bounded-level property.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.DiamondCovers

open Set Cardinal Topology Order SpecialAronszajn OrdinalCombinatorics

universe u

variable {X : Type u} [TopologicalSpace X]

namespace Cover

variable (V : Cover X)

private theorem discrete {T : Set Stage} {x : Stage → X}
    (hn : ∀ a ∈ T, x a ∉ V.initial a)
    {U : Stage → Set X} (ho : ∀ i, IsOpen (U i)) (hs : ∀ i, U i ⊆ V.v i)
    (hc : ∀ y, ∃ i, y ∈ U i)
    (ht : ∀ a ∈ T, ∀ b ∈ T, b < a → {i | x b ∈ U i} ⊆ Iio a) :
    DiamondMetaLindelof.IsDiscreteFamily (fun a : T ↦ closure {x a.val}) := by
  intro y
  obtain ⟨i, hi⟩ := hc y
  refine ⟨U i, ho i, hi, ?_⟩
  have mem {a : T} (ha : (closure {x a.val} ∩ U i).Nonempty) : x a.val ∈ U i := by
    obtain ⟨z, hz, hzi⟩ := ha
    obtain ⟨w, hw, hwx⟩ := mem_closure_iff.mp hz (U i) (ho i) hzi
    rwa [mem_singleton_iff.mp hwx] at hw
  have key {a b : T} (ha : x a.val ∈ U i) (hb : x b.val ∈ U i) : ¬a < b :=
    fun h ↦ hn _ b.property (mem_iUnion₂.mpr
      ⟨i, ht _ b.property _ a.property h (show i ∈ {j | x a.val ∈ U j} from ha), hs _ hb⟩)
  exact fun _ ha _ hb ↦ le_antisymm (le_of_not_gt (key (mem hb) (mem ha)))
    (le_of_not_gt (key (mem ha) (mem hb)))

private theorem separate_levels [CountablyParacompactSpace X] {T : Set Stage}
    {x : Stage → X}
    (hd : DiamondMetaLindelof.IsDiscreteFamily (fun a : T ↦ closure {x a.val}))
    (f : Stage → ℕ) :
    ∃ h : Stage → ℕ, ∀ a ∈ T, x a ∉ closure (V.low h a (f a)) := by
  obtain ⟨U, ho, hc, hf⟩ :=
    CountablyParacompactCwh.exists_locallyFinite_open_cover_fibres
      (fun _ ↦ isClosed_closure) hd (fun a ↦ f a.val)
  have bounds (i : Stage) : ∃ n, ∀ k, (U k ∩ V.v i).Nonempty → k < n := by
    obtain ⟨W, -, hw, hfin⟩ :=
      CountablyParacompactCwh.exists_open_finite_meet_of_isCompact hf (V.compact i)
    obtain ⟨k, hk⟩ := hfin.bddAbove
    exact ⟨k + 1, fun j ⟨z, hz, hzi⟩ ↦ Nat.lt_succ_of_le
      (hk (show j ∈ {t | (U t ∩ W).Nonempty} from ⟨z, hz, hw (subset_closure hzi)⟩))⟩
  choose h hh using bounds
  refine ⟨h, fun a ha hcl ↦ ?_⟩
  have hmem : x a ∈ U (f a) := hc ⟨a, ha⟩ (subset_closure (mem_singleton _))
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl _ (ho _) hmem
  obtain ⟨i, -, hzi⟩ := mem_iUnion₂.mp hz'
  obtain ⟨hle, hvi⟩ := V.mem_part.mp hzi
  exact (hh i _ ⟨z, hz, hvi⟩).not_ge hle


private theorem no_stationary_boundary [CountablyParacompactSpace X] (h : AllGuesses)
    {T : Set Stage} {x : Stage → X} (hT : IsStationary T)
    (hx : ∀ a ∈ T, x a ∈ closure (V.initial a))
    (hd : DiamondMetaLindelof.IsDiscreteFamily (fun a : T ↦ closure {x a.val})) : False := by
  classical
  have : Infinite Stage := aleph0_le_mk_iff.mp
    (DiamondMetaLindelof.stages.symm ▸ aleph0_lt_aleph_one.le)
  let e := Infinite.natEmbedding Stage
  obtain ⟨γ, hγ⟩ := h T hT
  let g (a i : Stage) := if hi : i < a then Function.invFun e (γ a ⟨i, hi⟩) else 0
  have aux (a : Stage) : ∃ k, (∃ n, x a ∈ closure (V.low (g a) a n)) →
      x a ∈ closure (V.low (g a) a k) := by
    by_cases hh : ∃ n, x a ∈ closure (V.low (g a) a n)
    · exact ⟨hh.choose, fun _ ↦ hh.choose_spec⟩
    exact ⟨0, fun h' ↦ (hh h').elim⟩
  choose f hf using aux
  obtain ⟨u, hu⟩ := V.separate_levels hd f
  obtain ⟨E, hE, hb⟩ := V.bounded_levels u
  obtain ⟨a, ⟨ha, hag⟩, hae⟩ := hγ (e ∘ u) hE
  have he (i : Stage) (hi : i < a) : g a i = u i := by
    unfold g
    rw [dite_eq_left hi, ← hag ⟨i, hi⟩]
    exact Function.leftInverse_invFun e.injective _
  refine hu a ha ?_
  rw [← V.low_congr he]
  apply hf
  obtain ⟨n, hn⟩ := hb a hae _ (hx a ha)
  exact ⟨n, by rwa [V.low_congr he]⟩

/-- The cover has clopen initial unions at every point of a club. -/
theorem club_clopen [CountablyParacompactSpace X] (h : AllGuesses) :
    ∃ E : Set Stage, IsClub E ∧ ∀ a ∈ E, IsClopen (V.initial a) := by
  let S := {a | ¬IsClosed (V.initial a)}
  have hns : ¬IsStationary S := by
    intro hS
    have counter (a : Stage) (ha : a ∈ S) :
        ∃ x, x ∈ closure (V.initial a) ∧ x ∉ V.initial a := by
      by_contra! hn
      exact ha (isClosed_of_closure_subset hn)
    obtain ⟨a₀, ha₀⟩ := hS.nonempty
    obtain ⟨x₀, -⟩ := counter a₀ ha₀
    have sel (a : Stage) : ∃ x, a ∈ S → x ∈ closure (V.initial a) ∧ x ∉ V.initial a := by
      by_cases ha : a ∈ S
      · exact ⟨(counter a ha).choose, fun _ ↦ (counter a ha).choose_spec⟩
      exact ⟨x₀, fun ha' ↦ (ha ha').elim⟩
    choose x hx using sel
    obtain ⟨U, ho, hs, hc, hpt⟩ := V.levels
    have hcf : Order.cof Stage ≠ ℵ₀ := by rw [cof_stage]; exact aleph0_lt_aleph_one.ne'
    let A (n : ℕ) := {a ∈ S | {i | x a ∈ U n i}.Countable}
    have ha : IsStationary (⋃ n, A n) := by
      refine hS.mono fun a h ↦ ?_
      obtain ⟨n, hn⟩ := hpt (x a)
      exact mem_iUnion.mpr ⟨n, h, hn⟩
    obtain ⟨n, hn⟩ := (isStationary_iUnion_iff_of_countable hcf).mp ha
    let B (a : Stage) := {i | a ∈ A n ∧ x a ∈ U n i}
    have hb (a : Stage) : (B a).Countable := by
      by_cases h : a ∈ A n
      · exact h.2.mono (fun i hi ↦ hi.2)
      simp [B, h]
    obtain ⟨E, hE, ht⟩ := closed_club B hb
    have hT : IsStationary (A n ∩ E) := by
      intro F hF
      rw [inter_assoc]
      exact hn (hE.inter hcf hF)
    refine V.no_stationary_boundary h (x := x) hT (fun a ha ↦ (hx a ha.1.1).1)
      (V.discrete (fun a ha ↦ (hx a ha.1.1).2) (ho n) (hs n) (hc n) ?_)
    exact fun a ha b hb hba i hi ↦ ht a ha.2 b hba (show i ∈ B b from ⟨hb.1, hi⟩)
  obtain ⟨E, hE, he⟩ := not_isStationary_iff.mp hns
  exact ⟨E, hE, fun a ha ↦ ⟨by_contra fun hn ↦ disjoint_left.mp he hn ha,
    isOpen_biUnion fun i _ ↦ V.op i⟩⟩

end Cover

end TopologyByExample.DiamondCovers
