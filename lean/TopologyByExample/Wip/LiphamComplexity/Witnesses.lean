/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LiphamComplexity.Uniformization
public import TopologyByExample.Wip.LiphamComplexity.Charts

/-!
# A descriptive obstruction to localized cuts

Code a choice of anchor, colour and two open sides by one real. The relation
of successful choices is coanalytic, but the projection of every analytic
subrelation is meagre.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace MeasureTheory

namespace TopologyByExample.LiphamComplexity

open DescriptiveSetTheory Uniformization

local instance : PolishSpace Colouring := {}

variable {X : Type*} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
  {d : ℕ → X}

private def read (k : ℕ) (t : Colouring) (i : ℕ) : Bool := t (Nat.pair k i)

private theorem read_continuous (k : ℕ) : Continuous (read k) :=
  continuous_pi fun _ ↦ continuous_apply _

private def tag (n i : ℕ) : Bool := decide (i = n)

private theorem tag_injective : Function.Injective tag := by
  intro i j h
  simpa [tag] using congrFun h i

private theorem code (n : ℕ) (l r : Colouring) :
    ∃ t, read 0 t = l ∧ read 1 t = r ∧ read 2 t = tag n := by
  refine ⟨fun i ↦ if i.unpair.1 = 0 then l i.unpair.2 else
    if i.unpair.1 = 1 then r i.unpair.2 else tag n i.unpair.2, ?_⟩
  simp [funext_iff, read]

/-- Totality of a coanalytic relation of cuts with small analytic subrelations. -/
theorem HasLocalizedCuts.witnesses (h : HasLocalizedCuts d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ Q : Set (Colouring × Colouring), AnalyticSet Qᶜ ∧ SmallProjections Q ∧
      ∀ c, ∃ t, (c, t) ∈ Q := by
  obtain ⟨A, hc, ha⟩ := h
  obtain ⟨a, hmem, -⟩ := ha (fun _ ↦ false)
  have : Countable A := hc.to_subtype
  have : Nonempty A := ⟨⟨a, hmem⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (A × Bool)
  obtain ⟨E, ho, hh⟩ := Anchors.opens_code (d 0)
  let T (n : ℕ) := {z : Colouring × Colouring | read 2 z.2 = tag n}
  have hT (n) : IsClosed (T n) :=
    isClosed_eq ((read_continuous 2).comp continuous_snd) continuous_const
  let U (k : ℕ) := (fun t : (Colouring × Colouring) × X ↦ (read k t.1.2, t.2)) ⁻¹' E
  have hu (k) : IsOpen (U k) :=
    ho.preimage (((read_continuous k).comp continuous_fst.snd).prodMk continuous_snd)
  let G (n : ℕ) := {z : Colouring × Colouring | (e n).1.val.Allows (e n).2 z.1
      {x | (z, x) ∈ U 0} {x | (z, x) ∈ U 1}}
  let Q := ⋃ n, T n ∩ G n
  refine ⟨Q, coanalytic_iUnion fun n ↦ coanalytic_inter
    (hT n).isOpen_compl.measurableSet.analyticSet
    ((e n).1.val.coanalytic_allows _ ht continuous_fst (hu 0) (hu 1)), ?_, ?_⟩
  · intro S hs hs'
    have hS : S ⊆ ⋃ n, S ∩ T n := by
      intro z hz
      obtain ⟨n, h, -⟩ := mem_iUnion.mp (hs hz)
      exact mem_iUnion.mpr ⟨n, hz, h⟩
    refine IsMeagre.mono (s := Prod.fst '' (⋃ n, S ∩ T n)) (image_mono hS) ?_
    rw [image_iUnion]
    refine isMeagre_iUnion fun n ↦ (e n).1.val.analytic_image_meagre (e n).2 hx
      continuous_fst (hu 0) (hu 1) (analyticSet_inter hs' (hT n).analyticSet) ?_
    intro z hz
    obtain ⟨m, hm, hg⟩ := mem_iUnion.mp (hs hz.1)
    have hnm := tag_injective ((show read 2 z.2 = tag n from hz.2).symm.trans hm)
    exact (hnm.symm ▸ hg : z ∈ G n)
  · intro c
    obtain ⟨a, ha', b, L, R, hl, hr, h⟩ := ha c
    obtain ⟨n, hn⟩ := he (⟨a, ha'⟩, b)
    obtain ⟨l, rfl⟩ := hh L hl
    obtain ⟨r, rfl⟩ := hh R hr
    obtain ⟨t, h₀, h₁, h₂⟩ := code n l r
    refine ⟨t, mem_iUnion.mpr ⟨n, h₂, ?_⟩⟩
    change (e n).1.val.Allows (e n).2 c {x | (read 0 t, x) ∈ E} {x | (read 1 t, x) ∈ E}
    rw [hn, h₀, h₁]
    exact h

/-- A localized example yields a Δ¹₂ set of reals without the Baire property. -/
theorem HasLocalizedCuts.irregular (h : HasLocalizedCuts d)
    (hx : ∀ F : Set X, F.Finite → F ⊆ range d → IsPreconnected Fᶜ)
    (ht : AnalyticSet (univ : Set X)) :
    ∃ A : Set Colouring, Delta12 A ∧ ¬BaireMeasurableSet A := by
  obtain ⟨Q, hq, hs, he⟩ := h.witnesses hx ht
  obtain ⟨f, -, -, n, hd, hn⟩ := hs.select hq he
  exact ⟨_, hd, hn⟩

end TopologyByExample.LiphamComplexity
