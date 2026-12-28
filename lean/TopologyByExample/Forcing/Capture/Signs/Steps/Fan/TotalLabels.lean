/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Steps.Fan.CompareLabels
public import TopologyByExample.Forcing.Capture.Signs.Names.SequenceArray
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelLaw
public import TopologyByExample.Forcing.Definability.Operations

/-!
# Every fan name receives a label

The domain contains the stems deciding a letter and is closed under
passing from a large set of children to the parent. Pruning a tree
of missing labels would exclude every decision of the name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan.Labelling

open TransitiveModel

open CaptureIteration CaptureEvents Capture.Trace CaptureSmall CaptureSmall.Germ Filter

open CaptureRank LabelRule

variable {M : CTM.{u}} {F : System M.carrier} {S X B T : ZFSet.{u}}
  {E A s t y z f x : ZFSet.{u}} (p : Labelling F S X B T)

open CreatureQSet (snoc_mem_model)

/-- A decision of a single letter is a derivation at this stem. -/
theorem of_value (hE : E ∈ M.carrier) (hs : s ∈ finSeqs ZFSet.omega)
    (hy : y ∈ T) (hv : Value F (At E) s y) : p.Computes E s y := by
  obtain ⟨A, ha⟩ := p.graph hE
  exact ha.holds_iff.mpr (ha.step A ha.mem (fun _ h ↦ h) s hs y (p.sub hy)
    ((p.step_iff hs).mpr (.inl ⟨hy, hv⟩)))

/-- A presentation of the child labels on a filter set determines the parent label. -/
theorem of_children (hE : E ∈ M.carrier) (hs : s ∈ finSeqs ZFSet.omega)
    (hf : Germ.Array S B f) (hx : x ∈ S) (hy : y ∈ S)
    (hl : (p.node s hs).Label f x y)
    (h : Large (F.fan s) fun k ↦ p.Computes E (snoc s k) (atLetter f x k)) :
    p.Computes E s y := by
  obtain ⟨A, ha⟩ := p.graph hE
  refine ha.holds_iff.mpr (ha.step A ha.mem (fun _ h ↦ h) s hs y hy
    ((p.step_iff hs).mpr (.inr ⟨f, hf, x, hx, hl, ?_⟩)))
  exact ((p.children_iff hs _).mpr h).mono fun _ h ↦ ha.holds_iff.mp h

private theorem parent (ha : p.Graph E A) (hs : s ∈ finSeqs ZFSet.omega)
    (h : Large (F.fan s) fun k ↦ snoc s k ∈ dom A) : s ∈ dom A := by
  obtain ⟨D, hd, he⟩ := h
  obtain ⟨hm, hu⟩ := (mem_powersetIn omega_mem).mp ((F.ultra _ hs).sub hd)
  have hA := ha.mem
  have hv := trans (finSeqs_mem_of_mem (omega_mem (M := M.carrier))) hs
  have hp : Definable2 M.carrier fun k z ↦ k ∈ D → ZFSet.pair (snoc s k) z ∈ A := by
    zfdef [definable_snoc, snoc_mem_model]
  let u := p.node s hs
  obtain ⟨f, hf, hh⟩ := array_of_choice u.stored u.frame.alg hp fun k _ ↦ by
    by_cases hk : k ∈ D
    · obtain ⟨y, hy⟩ := mem_dom.mp (he k hk)
      exact ⟨_, (ZFSet.pair_mem_prod.mp (ha.sub hy)).2, fun _ ↦ hy⟩
    exact ⟨_, p.sub p.empty, fun h ↦ (hk h).elim⟩
  obtain ⟨y, ⟨hy, hl⟩, -⟩ := u.unique hf (p.sub p.empty)
  refine mem_dom.mpr ⟨_, ha.step A hA (fun _ h ↦ h) s hs y hy
    ((p.step_iff hs).mpr (.inr ⟨f, hf, ∅, p.sub p.empty, hl, ?_⟩))⟩
  exact (p.children_iff hs (fun k ↦ ZFSet.pair (snoc s k) (atLetter f ∅ k) ∈ A)).mpr
    ⟨D, hd, fun k hk ↦ hh ∅ (p.sub p.empty) k (hu hk) hk⟩

/-- Every graph of a name has a label at every stem. -/
theorem total {a : F.poset.ElementName T} (h : a.Realizes E) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ y ∈ S, p.Computes E s y := by
  obtain ⟨A, ha⟩ := p.graph h.code.mem
  let R t (_ : ZFSet.{u}) := t ∈ dom A
  let D q (_ : ZFSet.{u}) := ∃ y ∈ T, At E q y
  have hv : Value F D s ∅ := by
    obtain ⟨u, hu, ht⟩ := stem F hs
    refine ⟨_, hu, F.poset.le_one _ hu, ht, fun q hq _ ↦ ?_⟩
    obtain ⟨G, hg, hqG⟩ := exists_generic M F.poset hq
    let x : F.poset.Generics := ⟨G, hg⟩
    obtain ⟨v, hv, he⟩ := (h.iff x _).mpr rfl
    obtain ⟨r, hr, hrq, hrv⟩ := hg.directed hqG hv
    exact ⟨_, hg.subset hr, hrq, _, a.mem x, h.code.down hrv he⟩
  have hd := prod_mem (dom_mem ha.mem) (omega_mem (M := M.carrier))
  suffices ZFSet.pair s ∅ ∈ ZFSet.prod (dom A) ZFSet.omega by
    obtain ⟨y, hy⟩ := mem_dom.mp (ZFSet.pair_mem_prod.mp this).1
    exact ⟨_, (ZFSet.pair_mem_prod.mp (ha.sub hy)).2, ha.holds_iff.mpr hy⟩
  refine CaptureRank.complete (R := R) hd (empty_mem _) ?_ ?_ hv
  · intro t ht hh
    refine ZFSet.pair_mem_prod.mpr ⟨?_, ZFSet.omega_zero⟩
    rcases hh with h | ⟨U, hu, hk⟩
    · exact h
    exact p.parent ha ht ⟨_, hu, fun _ he ↦ (ZFSet.pair_mem_prod.mp (hk _ he)).1⟩
  rintro q hq t ht ⟨y, hy, he⟩
  have hts := (F.mem_poset.mp hq).1.2.1 ht.1
  exact mem_dom.mpr ⟨y, ha.holds_iff.mp (p.of_value h.code.mem hts hy
    (value_iff.mpr ⟨q, hq, ht, h.code.forces he⟩))⟩

variable {T' Z i : ZFSet.{u}}

/-- All rows of the table represent the pure equality relation at their stem. -/
theorem labelLaw (hi : i ∈ aleph1In M.carrier) (hold : T ⊆ T')
    (hnew : ∀ t ∈ finSeqs ZFSet.omega, ∀ z ∈ S, HasTag (ZFSet.pair p.b t) z → z ∈ T')
    (hz : ∀ E ∈ M.carrier, E ⊆ ZFSet.prod F.poset.P T → ∀ y ∈ T', LabelAt Z i E y ↔
      p.Computes E (apply p.m i) y) :
    LabelLaw F.poset T T' (apply p.W i) Z i := by
  have hs := p.numbers.stem_at i
  constructor
  · intro a E ha
    obtain ⟨y, hy, hl⟩ := p.total ha hs
    have hm : y ∈ T' := by
      rcases p.range ha.code.mem hl with h | ⟨t, ht, -, hh⟩
      · exact hold h
      exact hnew t ht y hy hh
    exact ⟨y, hm, (hz E ha.code.mem ha.code.sub y hm).mpr hl⟩
  · intro a b E D ha hb y hy hl z hu hl'
    rw [p.eq_iff ha hb ((hz E ha.code.mem ha.code.sub y hy).mp hl)
      ((hz D hb.code.mem hb.code.sub z hu).mp hl')]
    exact exists_congr fun _ ↦ by rw [p.rows hi, and_assoc]
  intro a E ha y hy hl t h
  obtain ⟨q, hq, ht⟩ := stem F hs
  obtain ⟨G, hg, -⟩ := exists_generic M F.poset hq
  have hm : t ∈ T := h ⟨G, hg⟩ ▸ a.mem ⟨G, hg⟩
  exact (p.constant_iff ha ((hz E ha.code.mem ha.code.sub y hy).mp hl) hm).mpr
    ⟨q, hq, ht, fun x _ ↦ h x⟩

end TopologyByExample.Forcing.CaptureFan.Labelling
